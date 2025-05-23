From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 23 May 2025 14:58:06 +0000
Message-ID: <407590.c2904724155@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2904724155
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading 13 more MB doesn't seem like a deal breaker to me
```
% xz -z /nix/store/qvgvzw12nn1n7mln4dysidm8i1dvnyxk-qsv-4.0.0/bin/qsv -c > before
% xz -z /nix/store/g31512vjlyhag4pqkvb0xk7y40v8bam0-qsv-4.0.0/bin/qsv -c > after
% ls -lh before after
-rw-r--r-- 1 misuzu users  22M May 23 17:50 after
-rw-r--r-- 1 misuzu users 9.6M May 23 17:50 before
% ls -lh /nix/store/qvgvzw12nn1n7mln4dysidm8i1dvnyxk-qsv-4.0.0/bin/qsv
-r-xr-xr-x 1 root root 41M Jan  1  1970 /nix/store/qvgvzw12nn1n7mln4dysidm8i1dvnyxk-qsv-4.0.0/bin/qsv
% ls -lh /nix/store/g31512vjlyhag4pqkvb0xk7y40v8bam0-qsv-4.0.0/bin/qsv
-r-xr-xr-x 1 root root 101M Jan  1  1970 /nix/store/g31512vjlyhag4pqkvb0xk7y40v8bam0-qsv-4.0.0/bin/qsv
```
