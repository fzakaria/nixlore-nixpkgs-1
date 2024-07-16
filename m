From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Improve JDK infrastucture
Date: Tue, 16 Jul 2024 08:33:01 +0000
Message-ID: <313216.c2230327618@nixpkgs.nixlore.dev>
In-Reply-To: <313216@nixpkgs.nixlore.dev>
References: <313216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313216#issuecomment-2230327618
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation of openjdk is also wildly broken, as the entire dependencies within javaPackages do not get spliced properly, and several dependencies are added as buildInputs instead of nativeBuildInputs
