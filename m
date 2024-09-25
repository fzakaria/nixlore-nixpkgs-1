From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 11:53:56 +0000
Message-ID: <339059.c2373870340@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2373870340
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to package ente-auth a few weeks before, but got stuck: one of the flutter dependencies called [sqlite3_flutter_libs](https://github.com/ente-io/ente/blob/auth-v3.1.3/auth/pubspec.yaml#L97) tries to download the native sqlite3, even though `sqlite` is specified in the build input. I'm surprised you don't have this in `pubspec.lock.json`, how did you generate this file?

Also I'd be happy to be a maintainer too :)
