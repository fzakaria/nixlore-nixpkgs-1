From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 04:24:38 +0000
Message-ID: <347374.c2401286893@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2401286893
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure enough, it works fine with a fake SSH executable present during the build. So I think I'll amend my pull request to not use the openssh package, it's unnecessary.
