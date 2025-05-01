From: "ibrokemypie" <ibrokemypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Thu, 01 May 2025 09:59:07 +0000
Message-ID: <400425.c2844573592@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-2844573592
X-GitHub-Login: ibrokemypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed .cache and still seem to get the same error:
```
nu> mv .cache .cache.bak
nu> plexamp
Main: restoring window state from /home/noodle/.config/Plexamp/window-state-plexamp-main.json
Started Media Service: false
Linux: Registering MPRIS service.
libEGL warning: egl: failed to create dri2 screen
Fatal glibc error: tpp.c:83 (__pthread_tpp_change_priority): assertion failed: new_prio == -1 || (new_prio >= fifo_min_prio && new_prio <= fifo_max_prio)
[107175:0501/195820.066466:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=134
Error: GPU process (undefined) crashed (134) :(
Quitting...
```
