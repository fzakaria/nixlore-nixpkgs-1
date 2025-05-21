From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 2.15.3 -> 2.16.1
Date: Wed, 21 May 2025 11:57:50 +0000
Message-ID: <408942.c2897679477@nixpkgs.nixlore.dev>
In-Reply-To: <408942@nixpkgs.nixlore.dev>
References: <408942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408942#issuecomment-2897679477
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @a-kenji, looks like it's also failing on my side for the same reason.

The service failed because: `paperless-web.service: State 'stop-sigterm' timed out. Killing.`

Then,
```log
postgres: waiting for unit paperless-web.service
!!! Test "Exporter" failed with error: "unit "paperless-web.service" reached state "failed""
!!! Traceback (most recent call last):
!!!   File "<string>", line 76, in <module>
!!!     test_paperless(postgres)
!!!   File "<string>", line 56, in test_paperless
!!!     node.wait_for_unit("paperless-web.service")
!!! 
!!! RequestedAssertionFailed: unit "paperless-web.service" reached state "failed"
```
