From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.branca: disable failing tests, python313Packages.folium: disable failing tests
Date: Sat, 01 Feb 2025 13:09:57 +0000
Message-ID: <378527.c2628947897@nixpkgs.nixlore.dev>
In-Reply-To: <378527@nixpkgs.nixlore.dev>
References: <378527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378527#issuecomment-2628947897
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378527`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.msticpy
- python312Packages.msticpy.dist

  :white_check_mark: 9 packages built:

- home-assistant-component-tests.azure_data_explorer
- python312Packages.azure-kusto-data
- python312Packages.azure-kusto-data.dist
- python312Packages.azure-kusto-ingest
- python312Packages.azure-kusto-ingest.dist
- python313Packages.azure-kusto-data
- python313Packages.azure-kusto-data.dist
- python313Packages.azure-kusto-ingest
- python313Packages.azure-kusto-ingest.dist
