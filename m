From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 13:48:19 +0000
Message-ID: <395109.c2769425565@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#issuecomment-2769425565
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-read the upstream docs, and the cnsprcy repo holds the library (hence no binary output), with the sourcecode for the binary being in the `cnspr` branch. I'm looking into how to specify branch with `fetchFromSourcehut` (@eljamm any insight?).

Fortunately, there is a `Cargo.lock` file here!
