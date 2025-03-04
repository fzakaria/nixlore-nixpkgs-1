From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Tue, 04 Mar 2025 07:24:21 +0000
Message-ID: <305015.c2696458742@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2696458742
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leonbreedt reduce the number of parallel jobs. There was a related discussion somewhere. I'm currently only on my phone. I'm afraid 64GB SSD might be too small. You could try to use another host as build server. I have no experience with that myself yet.
