From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Wed, 02 Apr 2025 20:51:02 +0000
Message-ID: <386646.c2773710996@nixpkgs.nixlore.dev>
In-Reply-To: <386646@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#issuecomment-2773710996
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Starting today this suddenly got weirdly slow. Like unusable slow.~~

~~It also doesnt recognize that im logged in and playing at all. The only errors i can see in the log are all the same thing. They are all `RuntimeError: main thread is not in main loop`~~

~~One example:~~
```py
Exception in thread Journal worker:
Traceback (most recent call last):
  File "/usr/lib/python3.11/threading.py", line 1045, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.11/threading.py", line 982, in run
    self._target(*self._args, **self._kwargs)
  File "/app/edmarketconnector/monitor.py", line 452, in worker
    self.root.event_generate('<<JournalEvent>>', when="tail")
  File "/app/lib/python3.11/site-packages/tkinter/__init__.py", line 1858, in event_generate
    self.tk.call(args)
RuntimeError: main thread is not in main loop
```
~~Can you test this on your side as well and let me know if this is a universal issue or something only happening for me?~~
