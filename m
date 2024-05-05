From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.39.0 -> 1.45.1
Date: Sun, 05 May 2024 20:28:52 +0000
Message-ID: <309345.r2039788592@nixpkgs.nixlore.dev>
In-Reply-To: <309345@nixpkgs.nixlore.dev>
References: <309345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309345#pullrequestreview-2039788592
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A simple update won't work. The new version depends on a unpackaged python dependency `curl_cffi`, which depends on `curl-impersonate`, which has `meta.knownVulnerabilities` https://github.com/NixOS/nixpkgs/blob/0b7ae75f536b89cd001738e76cd0ea5c24b752a1/pkgs/tools/networking/curl-impersonate/default.nix
