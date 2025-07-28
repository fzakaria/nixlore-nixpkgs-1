From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 2.7.3 -> 2.10.5
Date: Mon, 28 Jul 2025 13:57:08 +0000
Message-ID: <396544.c3127365219@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544#issuecomment-3127365219
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved merge conflict and rebased on fresh master. Summon @gbpdt, @bhipple and @ingenieroariel for review.
 
2.11 is available upstream though they started to unify the code with 3.x and it requires significant change of the package, I will try to package both 2.11 and latest 3.x but I'd like 2.10.5 to be merged so that I needn't update it once more.
