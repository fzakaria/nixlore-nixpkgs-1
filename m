From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: excessive log entries if using docker
Date: Wed, 21 Feb 2024 14:42:59 +0000
Message-ID: <290267.c1956804929@nixpkgs.nixlore.dev>
In-Reply-To: <290267@nixpkgs.nixlore.dev>
References: <290267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290267#issuecomment-1956804929
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dockershim not docker as a management environment. Integrating with an
application that is bundled with its UI in “docker desktop” and uses
dockerd environment. For support - and development in general - it is much
easier to have a single container engine/toolkit than multiple. In this
case much less friction for the end user.

That being said I do hope there is a “—podman” flag added. Next project is
a similar scenario but “podman” user facing application instead of docker.
Perhaps just a socket endpoint change on that one will be enough.

So not so much dockershim as much as the rest of the docker product
environment.

On Wed, Feb 21, 2024 at 01:57 Jairo Llopis ***@***.***> wrote:

> Maybe an obvious question to ask, but wasn't docker deprecated by k8s a
> long time ago <https://kubernetes.io/blog/2020/12/02/dockershim-faq/>? Is
> it worth it worrying about something deprecated not working properly?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/290267#issuecomment-1956172872>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABUGXHU4D65QLGOSTQZMDILYUWZFVAVCNFSM6AAAAABDR2IVCGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNJWGE3TEOBXGI>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
