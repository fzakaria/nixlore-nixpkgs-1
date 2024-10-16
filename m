From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fido2-manage: init at 0-unstable-2024-09-24
Date: Wed, 16 Oct 2024 12:30:18 +0000
Message-ID: <347516.c2416706119@nixpkgs.nixlore.dev>
In-Reply-To: <347516@nixpkgs.nixlore.dev>
References: <347516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347516#issuecomment-2416706119
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 what is the general sentiment on using `with`? Fore example is it preferred to use `with lib.maintainers; [ Srylax ]` or `[ lib.maintainers.Srylax ]`?
