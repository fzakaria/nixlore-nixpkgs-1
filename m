From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiconthemes: move qtsvg into propagatedBuildInputs
Date: Wed, 19 Feb 2025 08:31:05 +0000
Message-ID: <383197.c2667904533@nixpkgs.nixlore.dev>
In-Reply-To: <383197@nixpkgs.nixlore.dev>
References: <383197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383197#issuecomment-2667904533
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really weird cause it has [part of logic](https://invent.kde.org/frameworks/kiconthemes/-/blob/master/src/kicontheme.cpp?ref_type=heads#L68) forcing breeze but breeze-icons would be [a better fit](https://invent.kde.org/frameworks/breeze-icons/-/blob/master/src/lib/breezeicons.cpp?ref_type=heads#L16) I believe
