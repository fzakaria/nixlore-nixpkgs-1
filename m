From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-package: init at 0.17.2
Date: Wed, 23 Apr 2025 11:55:21 +0000
Message-ID: <399311.c2824037801@nixpkgs.nixlore.dev>
In-Reply-To: <399311@nixpkgs.nixlore.dev>
References: <399311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399311#issuecomment-2824037801
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > does this also deactivate the `pythonImportCheck`?
> 
> No, you can see it in the log while building it.
> 
> ```
> ❯ nix-build -A python312Packages.ament-package
> this derivation will be built:
>   /nix/store/4hx6blvv4jjmm8vz2h1qq6anq1qpq9y2-python3.12-ament-package-0.17.2.drv
> building '/nix/store/4hx6blvv4jjmm8vz2h1qq6anq1qpq9y2-python3.12-ament-package-0.17.2.drv'...
> ...
> Running phase: pythonCatchConflictsPhase
> Running phase: pythonRemoveBinBytecodePhase
> Running phase: pythonImportsCheckPhase
> Executing pythonImportsCheckPhase
> Check whether the following modules can be imported: ament_package
> /nix/store/042k0rykps0jir2x668128b45xj38282-python3.12-ament-package-0.17.2
> ```

done
