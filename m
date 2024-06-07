From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Fri, 07 Jun 2024 14:12:27 +0000
Message-ID: <309642.c2154933395@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2154933395
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error while running it:

Try adding these:

```
nativeBuildInputs = [
  gobject-introspection # Idk needed or not, try with and without it
  wrapGAppsHook4
];

buildInputs = [
  libadwaita
];

dependencies = [
  # ...
  pygobject3
];
```
