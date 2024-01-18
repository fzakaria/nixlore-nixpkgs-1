From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Thu, 18 Jan 2024 10:06:30 +0000
Message-ID: <279870.c1898170080@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-1898170080
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait or contribute, until we can get to this issue (right now, the azure-cli fails to build in Master and tests are failing for version 2.56.0, we're focusing our efforts on fixing those issue first), see #281213 #281183 

The vscode `bicep` must be statically built, if you can find the path to the file and run `file` on it or check the `ldd` output if it is not statically compiled.
