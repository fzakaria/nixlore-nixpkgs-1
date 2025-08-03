From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20250127.1 -> 20250512.1
Date: Sun, 03 Aug 2025 22:05:33 +0000
Message-ID: <417600.c3148728853@nixpkgs.nixlore.dev>
In-Reply-To: <417600@nixpkgs.nixlore.dev>
References: <417600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417600#issuecomment-3148728853
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have been a new attribute name - now `abseil-cpp_202501` points to 202505….
> 
> Various downstream consumers (like or-tools) are extremely picky about abseil-cpp versions, we shouldn't lie here.

You are perfectly right. Thanks for handling that!
