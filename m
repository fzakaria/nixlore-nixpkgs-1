From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 18:45:15 +0000
Message-ID: <403993.r2813532625@nixpkgs.nixlore.dev>
In-Reply-To: <403993@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#pullrequestreview-2813532625
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @booxter , that looks quite alright.  I tested (your commit, as well as your commit merged with https://github.com/NixOS/nixpkgs/pull/403064 ):

* `zoom-us.tests` build/pass
* the update script is broken (my fault!), but should be easily fixable with another commit (see inline comment)

Otherwise, I approve!
