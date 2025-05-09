From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install dllcamlzip.so into the stublibs directory
Date: Fri, 09 May 2025 08:27:29 +0000
Message-ID: <405401.c2865638029@nixpkgs.nixlore.dev>
In-Reply-To: <405401@nixpkgs.nixlore.dev>
References: <405401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405401#issuecomment-2865638029
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't move the library because I am not sure if another package expects to find it in `site-lib/zip`. Your patch is sufficient to solve my issue or I have to move the library in `postInstall` too?
