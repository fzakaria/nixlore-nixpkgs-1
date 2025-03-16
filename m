From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Sun, 16 Mar 2025 10:43:26 +0000
Message-ID: <388821.c2727326810@nixpkgs.nixlore.dev>
In-Reply-To: <388821@nixpkgs.nixlore.dev>
References: <388821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388821#issuecomment-2727326810
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this could be unrelated, but I'm getting errors since this update on the zfs-zed daemon

Mar 16 10:40:17 bee zed[3603248]: ZFS Event Daemon 2.3.1-1 (PID 3603248)
Mar 16 10:40:17 bee zed[3603248]: Failed to seek to eid=0
Mar 16 10:40:17 bee zed[3603248]: Processing events since eid=0
Mar 16 10:40:17 bee zed[3603248]: Exiting
Mar 16 10:40:17 bee systemd[1]: zfs-zed.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit zfs-zed.service has successfully entered the 'dead' state.
Mar 16 10:40:17 bee systemd[1]: zfs-zed.service: Scheduled restart job,

it looks like the service is successful but keeps on being restarted, not sure what is happening exactly.
