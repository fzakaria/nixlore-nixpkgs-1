From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Thu, 04 Sep 2025 12:50:55 +0000
Message-ID: <411517.c3253553770@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#issuecomment-3253553770
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid I fixed `cohttp-lwt-jsoo` and added your suggested changes. `ocsigen_server` is a little bit more tricky. While there are changes in its main branch to support the new cohttp interface, the changes are not included in any release. I've created an issue https://github.com/ocsigen/ocsigenserver/issues/276. Attempting to build the latest HEAD I was required to package `logs-syslog`. But I still didn't get to build `ocsigenserver` should I create another PR tracking these changes or can I push here?
