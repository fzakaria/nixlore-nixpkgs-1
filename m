From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: circt: incompatible with cmake `find_package`
Date: Sat, 08 Mar 2025 13:43:38 +0000
Message-ID: <388175.c2708292217@nixpkgs.nixlore.dev>
In-Reply-To: <388175@nixpkgs.nixlore.dev>
References: <388175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388175#issuecomment-2708292217
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream should change them to `CMAKE_INSTALL_{BIN,LIB,INCLUDE}DIR` as a final solution. We can add a substitute or cmake override beforehand to temporarily solve this.
