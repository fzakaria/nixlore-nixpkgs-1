From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.16.0 -> 0.17.0
Date: Fri, 18 Oct 2024 10:26:22 +0000
Message-ID: <348762.c2422126797@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762#issuecomment-2422126797
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq true but IIUC it's also used to choose the toolchain version, and the default of `GOTOOLCHAIN` being `auto`, it means `go build` outside nixpkgs will in fact build with `1.22`. So semantically it's also the actually used version? Please correct me if I'm wrong.
