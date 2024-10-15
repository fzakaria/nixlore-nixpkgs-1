From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Tue, 15 Oct 2024 05:40:11 +0000
Message-ID: <348077.rc1800486816@nixpkgs.nixlore.dev>
In-Reply-To: <348077.rc1800157278@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev> <348077.rc1800157278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#discussion_r1800486816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -24,15 +25,16 @@ async def check_subprocess(*args, **kwargs):
>      Emulate check argument of subprocess.run function.

Sorry, I should have been clearer. I was not looking for them to be identical, just so that the review comments from the other PR are addressed. Cherry-picking works for me, though.
