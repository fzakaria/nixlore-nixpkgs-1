From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 15:24:45 +0000
Message-ID: <404891.r2854242339@nixpkgs.nixlore.dev>
In-Reply-To: <404891@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#pullrequestreview-2854242339
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use this but I cannot change the port, setting `port` doesn't seem to work:
```
May 20 17:19:29 sisko systemd[1]: Started OpenCloud - a secure and private way to store, access, and share your files.
May 20 17:19:30 sisko opencloud[2021480]: {"level":"error","service":"web","error":"listen tcp 127.0.0.1:9100: bind: address already in use","transport":"http","time":"2025-05-20T17:19:30+02:00","message":"Failed to start server"}
May 20 17:19:30 sisko opencloud[2021480]: {"level":"error","service":"web","error":"listen tcp 127.0.0.1:9100: bind: address already in use","transport":"http","server":"web","time":"2025-05-20T17:19:30+02:00","message":"Shutting down server"}
```
