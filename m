From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell-editor-services: init at 4.1.0
Date: Tue, 31 Dec 2024 11:54:11 +0000
Message-ID: <365312.c2566385377@nixpkgs.nixlore.dev>
In-Reply-To: <365312@nixpkgs.nixlore.dev>
References: <365312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365312#issuecomment-2566385377
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to start with
```
/nix/store/lnpjxfq8lvqb9j804cb45pb3kww98av3-powershell-editor-services-4.1.0/lib/PowerShellEditorServices/Start-EditorServices.ps1: The term '/nix/store/lnpjxfq8lvqb9j804cb45pb3kww98av3-powershell-editor-services-4.1.0/lib/PowerShellEditorServices/Start-EditorServices.ps1' is not recognized as a name of a cmdlet, function, script file, or executable program.
Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
```
