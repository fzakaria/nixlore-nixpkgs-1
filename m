From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lima not supporting vz in Mac - works when compiled manually
Date: Fri, 04 Oct 2024 09:52:35 +0000
Message-ID: <346006.c2393315285@nixpkgs.nixlore.dev>
In-Reply-To: <346006@nixpkgs.nixlore.dev>
References: <346006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346006#issuecomment-2393315285
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/346043, all that will need to be done is adding `apple-sdk_13` (or whatever) to `lima`’s `buildInputs`.
