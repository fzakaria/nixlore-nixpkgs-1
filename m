From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich should not check for new versions
Date: Tue, 29 Oct 2024 23:55:14 +0000
Message-ID: <352230.c2445531903@nixpkgs.nixlore.dev>
In-Reply-To: <352230@nixpkgs.nixlore.dev>
References: <352230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352230#issuecomment-2445531903
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could disable this by patching https://github.com/immich-app/immich/blob/19eb3ed8b986a380b4ced98885dfe22130e80b6a/server/src/services/system-config.service.spec.ts#L151.
