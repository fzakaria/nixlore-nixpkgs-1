From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Tracy_0.11.1_=E2=86=92_0.12.1?=
Date: Tue, 17 Jun 2025 14:09:39 +0000
Message-ID: <417177.c2980539792@nixpkgs.nixlore.dev>
In-Reply-To: <417177@nixpkgs.nixlore.dev>
References: <417177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-2980539792
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current error I am getting is 
```
error: 'GL_LINEAR_MIPMAP_LINEAR' was not declared in this scope
```
and
```
error: 'glCompressedTexImage2D' was not declared in this scope
```

both of which seem to be referenced in `/tracy/cmake/gl3w-extra-symbols.patch` ... sounds kinda suspicious... I can't see where that patch is supposed to be applied tho

Edit:
Oh it seems like `/tracy/cmake/imgui-loader.patch` doesn't get applied
