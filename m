From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uuu: fix passthru.updateScript version's regex to proper match the version
Date: Fri, 03 Jan 2025 11:31:24 +0000
Message-ID: <369752.c2569084199@nixpkgs.nixlore.dev>
In-Reply-To: <369752@nixpkgs.nixlore.dev>
References: <369752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369752#issuecomment-2569084199
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada, I saw the pull request you mentioned; however, I don't think the changes for this specific recipe are right. Without the change I'm making here, the package update will not succeed.

I noticed the error in this recipe when I ran the update script across all the packages I maintain.
