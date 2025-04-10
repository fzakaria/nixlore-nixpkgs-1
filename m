From: "calcmogul" <calcmogul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.wpilibsuite.vscode-wpilib
Date: Thu, 10 Apr 2025 16:21:16 +0000
Message-ID: <393313.c2794423013@nixpkgs.nixlore.dev>
In-Reply-To: <393313@nixpkgs.nixlore.dev>
References: <393313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393313#issuecomment-2794423013
X-GitHub-Login: calcmogul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is mainly (from what I can grasp) for other gametools that aren't necessarily directly tied to WPILib

You're thinking of the NI Game Tools installer. The WPILib installer is required for a functional VS Code install using the WPILib extension. In particular, the WPILib installer configures the IDE and Gradle to use the packaged version of Java and sets up some intellisense details. We also install a modified version of VS Code with everything bundled to avoid external upgrades breaking teams (VS Code upgrades have broken teams mid-season before).
