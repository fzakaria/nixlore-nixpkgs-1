From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nginx module `nginx-otel`
Date: Tue, 10 Dec 2024 20:28:08 +0000
Message-ID: <355118.c2532812107@nixpkgs.nixlore.dev>
In-Reply-To: <355118@nixpkgs.nixlore.dev>
References: <355118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355118#issuecomment-2532812107
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW adding the definition above to `services.nginx.additionalModules` results for me in the following error:

```
CMake Error: The source directory "/build/nginx-1.26.2" does not appear to contain CMakeLists.txt.
```
