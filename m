From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at v1.2
Date: Wed, 14 May 2025 10:01:41 +0000
Message-ID: <390349.c2879590082@nixpkgs.nixlore.dev>
In-Reply-To: <390349@nixpkgs.nixlore.dev>
References: <390349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390349#issuecomment-2879590082
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the application and can confirm it starts correctly, and the UI works as expected. However, the spinner in the bottom right continues to spin indefinitely because the backend (the language server) is missing. This behavior differs from the [Flathub version](https://flathub.org/apps/re.sonny.Eloquent), which includes the language server and works out-of-the-box.

I'm not sure if we want to include the language server with the application in NixOS, we can always configure the server ourselves of course, but it is inconsistent with the Flathub version.
