From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Sat, 20 Jan 2024 14:53:26 +0000
Message-ID: <279870.c1902119569@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-1902119569
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick workaround if bicep was packaged in nixpkgs, would be to configure the CLI to always use Bicep from the PATH, setting it to bicep.use_binary_from_path=True

I think packaging bicep and consuming it from PATH is likely the best solution. @hensou could you open a separate packaging request for bicep? I haven't package a dotnet app yet. 
https://github.com/Azure/bicep
