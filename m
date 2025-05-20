From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 15:39:50 +0000
Message-ID: <404891.c2894931403@nixpkgs.nixlore.dev>
In-Reply-To: <404891@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#issuecomment-2894931403
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to use this but I cannot change the port, setting `port` doesn't seem to work:
> 
> ```
> May 20 17:19:29 sisko systemd[1]: Started OpenCloud - a secure and private way to store, access, and share your files.
> May 20 17:19:30 sisko opencloud[2021480]: {"level":"error","service":"web","error":"listen tcp 127.0.0.1:9100: bind: address already in use","transport":"http","time":"2025-05-20T17:19:30+02:00","message":"Failed to start server"}
> May 20 17:19:30 sisko opencloud[2021480]: {"level":"error","service":"web","error":"listen tcp 127.0.0.1:9100: bind: address already in use","transport":"http","server":"web","time":"2025-05-20T17:19:30+02:00","message":"Shutting down server"}
> ```

The port changed though? The default is 9200, so you presumably have something else listening on 9100.
