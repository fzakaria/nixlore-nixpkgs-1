From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to proton-pass application
Date: Mon, 11 Nov 2024 16:48:50 +0000
Message-ID: <355095.c2468617277@nixpkgs.nixlore.dev>
In-Reply-To: <355095@nixpkgs.nixlore.dev>
References: <355095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355095#issuecomment-2468617277
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know where the problem is, and I apologize for this. As a temporary workaround, you can start proton-pass using the environment variable `ELECTRON_FORCE_IS_PACKAGED` set to the value `1`, just be aware that the tray icon won't load. 

I forgot to embed the TLS certificates inside the ASAR archive (I must have tested using an asar version I built locally instead of the one from the `result` folder). Will fix it ASAP, I am truly sorry for this!
