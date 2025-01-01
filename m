From: "Nairou" <Nairou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph (on `staging`)
Date: Wed, 01 Jan 2025 13:52:05 +0000
Message-ID: <359723.c2567018472@nixpkgs.nixlore.dev>
In-Reply-To: <359723@nixpkgs.nixlore.dev>
References: <359723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359723#issuecomment-2567018472
X-GitHub-Login: Nairou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ┃             ┌─ ⚠ python3.11-trustme-1.2.0 failed with exit code 1 after ⏱ 9s in pytestCheckPhase
> ┃          ┌─ ⏸ python3.11-requests-toolbelt-1.0.0
> ┃       ┌─ ⏸ python3.11-cheroot-10.0.1
> ┃    ┌─ ⏸ python3.11-cherrypy-18.10.0
> ┃ ┌─ ⏸ python3-3.11.10-env
> ┃ ⏸ ceph-19.2.0
> ```

Apologies for the noise, but what tool generates this nested dependency list?
