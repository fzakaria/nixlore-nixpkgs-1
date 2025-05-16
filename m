From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 16 May 2025 13:10:28 +0000
Message-ID: <380005.c2886683557@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2886683557
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would _also_ require the same `==` deprecation, assuming inputs and outputs were both stored within the `platform` structure.

(FWIW, explicitly *not* mixing them was my intention – it makes sense to me to separate inputs and computed values, because that is exactly what lets you compute new values from a modified input. However I realize that would be a considerably bigger change to disentangle all this stuff.)
