From: "RegularTetragon" <RegularTetragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: GDExtensions behave poorly
Date: Wed, 09 Jul 2025 23:25:52 +0000
Message-ID: <423915.c3054417308@nixpkgs.nixlore.dev>
In-Reply-To: <423915@nixpkgs.nixlore.dev>
References: <423915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423915#issuecomment-3054417308
X-GitHub-Login: RegularTetragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, the issue of this not working with
```
steam-run godot .
```
went away after I updated. However
```
godot .
```
Has the same error as described above.

It would still be nice if this was handled somehow that would allow for me to load gdextensions without steam-run
