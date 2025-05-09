From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install dllcamlzip.so into the stublibs directory
Date: Fri, 09 May 2025 08:29:08 +0000
Message-ID: <405401.c2865642056@nixpkgs.nixlore.dev>
In-Reply-To: <405401@nixpkgs.nixlore.dev>
References: <405401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405401#issuecomment-2865642056
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggested patch is sufficient: the installation will use the `stublibs` directory if it exists.
