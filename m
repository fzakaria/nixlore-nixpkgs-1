From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] star: rename to `rna-star`
Date: Fri, 04 Jul 2025 03:45:50 +0000
Message-ID: <422265.c3034340287@nixpkgs.nixlore.dev>
In-Reply-To: <422265@nixpkgs.nixlore.dev>
References: <422265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422265#issuecomment-3034340287
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we do not "have" to. Indeed, Repology does already map the nixpkgs `star` to their `rna-star` package name, 

https://repology.org/project/rna-star/versions

![image](https://github.com/user-attachments/assets/bb0f0975-166b-4bd9-adcc-bd347e5739c3)

However, `rna-star` is a better name for this package given its domain of applicability #421968 .
It had also fallen behind about 2 years https://github.com/alexdobin/STAR/releases/tag/STAR_2.7.10b_alpha_23-06-09 --> https://github.com/alexdobin/STAR/releases/tag/2.7.11a due to failed automatic version update detection, though this may be fixed now having explicitly added the `passthru.updateScript` in https://github.com/NixOS/nixpkgs/pull/420855 .

I will let @arcadio provide an opinion.
