From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: `modules.sh` should check JSON output for predictability
Date: Tue, 19 Dec 2023 21:19:37 +0000
Message-ID: <275264.c1863487292@nixpkgs.nixlore.dev>
In-Reply-To: <275264@nixpkgs.nixlore.dev>
References: <275264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275264#issuecomment-1863487292
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9999years Oh, I only just realised that your manual backports in https://github.com/NixOS/nixpkgs/pull/275462 and https://github.com/NixOS/nixpkgs/pull/275268 went to the staging branches. This isn't ideal, they should go to the main development branches (`release-*`) instead. Doesn't matter much though, it's just gonna take like up to a week now for the backports to land in the release channels.

I'll close the automatic backports, those won't be necessary. If you're wondering about the staging workflow, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
