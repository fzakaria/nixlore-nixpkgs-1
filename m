From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 6.0.0 -> 7.0.1
Date: Sun, 03 Nov 2024 17:50:12 +0000
Message-ID: <350989.c2453509979@nixpkgs.nixlore.dev>
In-Reply-To: <350989@nixpkgs.nixlore.dev>
References: <350989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350989#issuecomment-2453509979
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToasterUwU Further testing seems to have changed the results.  
The service suddenly works perfectly.
See: [screenshot](https://imgur.com/Eu6NZrN).

I am not sure what about my configuration that was changed, actively hunting down the culprit.

#### What's working?
- `rqbit server` downloads using `rqbit download` while the service is running.
- WebUI at `http://localhost:3030/web/`
- Standalone `rqbit download` specifying a download path without the service running
