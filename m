From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: excessive log entries if using docker
Date: Thu, 22 Feb 2024 13:17:34 +0000
Message-ID: <290267.c1959438312@nixpkgs.nixlore.dev>
In-Reply-To: <290267@nixpkgs.nixlore.dev>
References: <290267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290267#issuecomment-1959438312
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application I’m integrating with uses docker desktop. As in the UI is a
docker desktop plugin. When I connect my application in k3s to docker using
the —docker flag both applications can communicate and the existing user
interface reflects the data provided by my application.
Without the docker flag the applications do not communicate.

Outside of this logging issue everything works fine.

It would be useful to have this logging issue resolved.

On Thu, Feb 22, 2024 at 05:02 Jairo Llopis ***@***.***> wrote:

> But the CRI used by docker is containerd, just like k3s uses containerd by
> default. So why do you need docker in the picture? 🤔
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/290267#issuecomment-1959307045>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABUGXHU7YTHJLRXBMBJJNDDYU4XT3AVCNFSM6AAAAABDR2IVCGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNJZGMYDOMBUGU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
