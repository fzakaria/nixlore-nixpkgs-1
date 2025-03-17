From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Mon, 17 Mar 2025 18:28:18 +0000
Message-ID: <388067.c2730478349@nixpkgs.nixlore.dev>
In-Reply-To: <388067@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#issuecomment-2730478349
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downside of just patching the get and not the set is that bad values are still stored in the DB:

![image](https://github.com/user-attachments/assets/62c72094-02b5-4fd6-91b1-7ef49f130d84)


So if we patch I would patch both. But it also works only patching get
