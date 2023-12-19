From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.90.1 -> 0.92.0, opentelemetry-collector-contrib: 0.87.0 -> 0.92.0
Date: Tue, 19 Dec 2023 01:28:41 +0000
Message-ID: <273739.r1787950765@nixpkgs.nixlore.dev>
In-Reply-To: <273739@nixpkgs.nixlore.dev>
References: <273739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273739#pullrequestreview-1787950765
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests are failing:

```
       >                         Error:          Received unexpected error:
       >                                     listen tcp 127.0.0.1:8081: bind: address already in use
       >                        Test:           TestDefaultReceivers/collectd/lifecycle
```
