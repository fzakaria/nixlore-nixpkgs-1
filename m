From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Mon, 24 Feb 2025 08:39:28 +0000
Message-ID: <362637.c2677740187@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2677740187
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the rstudio-server error on aarch64-darwin:
> 
> ```
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/en_AU.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/eu_ES.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/id_ID.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/es_CR.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/es_AR.aff
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/es_CL.aff
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/es_VE.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/es_MX.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/sv_SE.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/en_US.dic
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/dictionaries/en_CA.aff
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/Resources/resources/mathjax-27
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/MacOS/node
>        > -- Installing: /nix/store/qfzf9qqqjvb1qamncx6kdw8knibfjr20-RStudio-2024.04.2+764/Applications/RStudio.app/Contents/MacOS/quarto
>        > CMake Error at src/cpp/session/cmake_install.cmake:262 (file):
>        >   file INSTALL cannot find
>        >   "/tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/dependencies/quarto/share":
>        >   No such file or directory.
>        > Call Stack (most recent call first):
>        >   src/cpp/cmake_install.cmake:48 (include)
>        >   src/cmake_install.cmake:43 (include)
>        >   cmake_install.cmake:63 (include)
>        >
>        > 
>        > make: *** [Makefile:120: install] Error 1
> ```

Should be fixed in theory
