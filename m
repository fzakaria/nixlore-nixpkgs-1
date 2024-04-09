From: "theomagellan" <theomagellan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Tue, 09 Apr 2024 09:14:16 +0000
Message-ID: <272221.c2044521615@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-2044521615
X-GitHub-Login: theomagellan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm just letting you know that the Stdenv fix still results in libcuda not being loaded.
I am overriding sunshine as to enable cudaSupport and cuda backendStdenv...
Is there something I am missing?
