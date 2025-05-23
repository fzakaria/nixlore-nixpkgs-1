From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Fri, 23 May 2025 10:48:51 +0000
Message-ID: <408577.c2904041114@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2904041114
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue! https://github.com/FreeCAD/FreeCAD/blob/62cc73c104ac623e37cf07a4afe5ab443179e6bd/src/3rdParty/salomesmesh/src/NETGENPlugin/NETGENPlugin_Mesher.cpp#L4187-L4204
this should be `/tmp/`
