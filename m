From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Thu, 23 May 2024 11:57:30 +0000
Message-ID: <269042.rc1611566820@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1611566820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/patches/disable-tests-that-require-network-access.patch b/pkgs/by-name/me/mesonlsp/patches/disable-tests-that-require-network-access.patch
> @@ -0,0 +1,75 @@
> [...]
> ++//       directoryName / "mesonlsp-main/Benchmarks/extract_git_data.sh";
> ++//   ASSERT_TRUE(std::filesystem::exists(mustExist));
> ++//   auto mustFailFilename = std::filesystem::path{randomFile() + "-3"};
> ++//   result =
> ++//       downloadFile("lnfvwoefvnwefvwvipwnefv2efvpov2nvov", mustFailFilename);
> ++//   ASSERT_FALSE(result);
> ++//   ASSERT_FALSE(std::filesystem::exists(mustFailFilename));
> ++// }

```suggestion
```
lets make the patch a bit shorter and easier to handle by just deleting the lines. Make sure to generate this locally, so that the line numbers above are correct
