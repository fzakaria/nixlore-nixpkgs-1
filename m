From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 22 Mar 2024 08:07:36 +0000
Message-ID: <290808.c2014548882@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-2014548882
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, that zip error is strange. Maybe you could have a look into the failed build folder (`--keep-failed`) and check the file/folder structure. Maybe some file/folder does actually not exists.

It looks like the osxsecurity & the zip libs should have been built both, though:

![image](https://github.com/NixOS/nixpkgs/assets/58295931/8c05fae3-473a-4505-9edd-0a29829a14f0)
