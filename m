From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu: allow config file argument
Date: Fri, 21 Jun 2024 01:39:24 +0000
Message-ID: <321234.c2181826560@nixpkgs.nixlore.dev>
In-Reply-To: <321234@nixpkgs.nixlore.dev>
References: <321234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321234#issuecomment-2181826560
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should i just move the dmenu directory

did you mean moving to pkgs/by-name? i think it'd be better to do that in a separate PR.


> is there something else to be done

please read this [section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
basically you need to squash format change commit into the other one and use a meaningful commit message 
"dmenu: allow config file argument" instead of "refactor"
![image](https://github.com/NixOS/nixpkgs/assets/2141853/1c05ea66-198c-43e8-9527-5919fd23eaa1)

as for nixpkgs-review, please try it again using pr number after pushing your final changes, and that should be less error prone. [usage](https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#usage)
