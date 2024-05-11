From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpp: 10.0.29 -> 10.0.30
Date: Sat, 11 May 2024 21:28:23 +0000
Message-ID: <310707.r2051259975@nixpkgs.nixlore.dev>
In-Reply-To: <310707@nixpkgs.nixlore.dev>
References: <310707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310707#pullrequestreview-2051259975
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds on mine aswell (x86-64 nixOS wsl)
```nix
\[\][nix-shell:/mnt/c/Users/USUARIO/Developer/nix/dpp]$\[\] ls /nix/store/0hf6axlcqrirxkk1i6xzzq2ppc3kbgcv-dpp-10.0.30/include/dpp
appcommand.h          discordclient.h       httpsclient.h     presence.h         thread.h
application.h         discordevents.h       integration.h     prune.h            timed_listener.h
auditlog.h            discordvoiceclient.h  intents.h         queues.h           timer.h
automod.h             dispatcher.h          invite.h          restrequest.h      unicode_emoji.h
ban.h                 dns.h                 isa               restresults.h      user.h
cache.h               dpp.h                 isa_detection.h   role.h             utility.h
channel.h             dtemplate.h           json_fwd.h        scheduled_event.h  version.h
cluster_coro_calls.h  emoji.h               json.h            sku.h              voiceregion.h
cluster.h             entitlement.h         json_interface.h  snowflake.h        voicestate.h
cluster_sync_calls.h  etf.h                 managed.h         socket.h           webhook.h
collector.h           event.h               message.h         sslclient.h        win32_safe_warnings.h
colors.h              event_router.h        misc-enum.h       stage_instance.h   wsclient.h
commandhandler.h      exception.h           nlohmann          stringops.h
coro                  export.h              once.h            sync.h
coro.h                guild.h               permissions.h     sysdep.h

\[\][nix-shell:/mnt/c/Users/USUARIO/Developer/nix/dpp]$\[\] ls /nix/store/0hf6axlcqrirxkk1i6xzzq2ppc3kb^C

\[\][nix-shell:/mnt/c/Users/USUARIO/Developer/nix/dpp]$\[\] ls /nix/store/0hf6axlcqrirxkk1i6xzzq2ppc3kbgcv-dpp-10.0.30/lib
cmake  libdpp.so  libdpp.so.10.0.30  pkgconfig

\[\][nix-shell:/mnt/c/Users/USUARIO/Developer/nix/dpp]$\[\]
```

Reviewed-by: xbz-24 <xbz-24@users.noreply.github.com>
