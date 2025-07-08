From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttrackml: init at 0.6.0
Date: Tue, 08 Jul 2025 03:17:52 +0000
Message-ID: <419269.rc2191391013@nixpkgs.nixlore.dev>
In-Reply-To: <419269.patch.5186488c7a78@nixpkgs.nixlore.dev>
References: <419269@nixpkgs.nixlore.dev> <419269.patch.5186488c7a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419269#discussion_r2191391013
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasttrackml/package.nix b/pkgs/by-name/fa/fasttrackml/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +        "TestImportTestSuite/Test_Ok/postgres->sqlite"
> +        "TestImportTestSuite/Test_Ok/postgres->sqlcipher"
> +        "TestImportTestSuite/Test_Ok/postgres->postgres"
> +        "TestListArtifactGSTestSuite/Test_Error"
> +        "TestListArtifactGSTestSuite/Test_Ok"
> +        "TestListArtifactS3TestSuite/Test_Error"
> +        "TestListArtifactS3TestSuite/Test_Ok"
> +        "Test_createNewMigration/MigrationModuleIsGenerated"

Could you add some comments about why they are failing?
