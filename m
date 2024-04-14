From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.05 -> 1.5.06
Date: Sun, 14 Apr 2024 15:10:52 +0000
Message-ID: <301570.c2054092885@nixpkgs.nixlore.dev>
In-Reply-To: <301570@nixpkgs.nixlore.dev>
References: <301570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301570#issuecomment-2054092885
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does lightburn maybe link an older/different version of xcb, or what is going on ?

It seems to bundle a version of qt5. Could be some environment variables messing with the plugin lookup process.
