From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 02:28:26 +0000
Message-ID: <370450.c2568620553@nixpkgs.nixlore.dev>
In-Reply-To: <370450@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#issuecomment-2568620553
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One logistical thought: in #208181, I made sure that automatic backports of updates would still merge cleanly in 24.11 (i.e. I deliberately didn't touch anything that touched the update script). Since this is effectively "deblobbing" the frontend build with no possibly breaking changes, I think we should try to get this merged first and backported, then I'll rebase against this change. What do you think?

(Another possible change that could be in between the unstable and 24.11 branches that I thought of which could work like this is a `mattermostLatest` which mean that we could offer both ESR and latest versions with the update script...)
