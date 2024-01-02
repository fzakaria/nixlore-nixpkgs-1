From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import 10.2.beta3 patches
Date: Tue, 02 Jan 2024 16:04:25 +0000
Message-ID: <278257.c1874218982@nixpkgs.nixlore.dev>
In-Reply-To: <278257@nixpkgs.nixlore.dev>
References: <278257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278257#issuecomment-1874218982
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux failure is due to a flaky test, known upstream (sagemath/sage#34772). Unsure what to do about it.
