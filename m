From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Sat, 21 Sep 2024 15:37:11 +0000
Message-ID: <340257.c2365230014@nixpkgs.nixlore.dev>
In-Reply-To: <340257@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#issuecomment-2365230014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's vendor blob hidden in https://github.com/barry-ran/QtScrcpyCore/tree/5f0359053fb67f2226fcc87919aee0de17d2079b/src/third_party/ffmpeg/lib, which makes it unable to build on other architectures (and we should avoid unneeded blobs), see ofBorg https://logs.ofborg.org/?key=nixos/nixpkgs.340257&attempt_id=fe9242e4-8d56-41ff-8b7f-b817305c2b7f. There should be some options lying somewhere in cmake files. Do you think you can handle it? I can help you if you can't.
