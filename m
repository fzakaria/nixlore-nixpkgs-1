From: "pyluyten" <pyluyten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NGINX: Add RATE LIMITING
Date: Fri, 28 Mar 2025 09:18:45 +0000
Message-ID: <393921.c2760646544@nixpkgs.nixlore.dev>
In-Reply-To: <393921@nixpkgs.nixlore.dev>
References: <393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393921#issuecomment-2760646544
X-GitHub-Login: pyluyten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Shawn. Yes you are right I have been able to ad rate-limiting thanks to appendHttpConfig. I was just confused because of the numerous options

This requested might be solved. At least it is for me. Maybe having the options would still be  better than using nginx verbatim config inside nixos config but I understand but if it is not inside the "scope" of the package
