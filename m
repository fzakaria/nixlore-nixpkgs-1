From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s_1_31: 1.31.1+k3s1 -> 1.31.2+k3s1
Date: Wed, 30 Oct 2024 20:24:54 +0000
Message-ID: <352182.c2448301286@nixpkgs.nixlore.dev>
In-Reply-To: <352182@nixpkgs.nixlore.dev>
References: <352182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352182#issuecomment-2448301286
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux` is indeed good.

`aarch64-linux` errors as:
- k3s-1.31.2+k3s1-multi-node.log
   https://termbin.com/e04z

![image](https://github.com/user-attachments/assets/a8c622a5-d60c-436a-aa28-37f961cb7dd7)

Possibility: The problem might be Raspberry Pi 4 not having enough resources for running the test. I have not tested in any other better host. Feel free to ignore this.
