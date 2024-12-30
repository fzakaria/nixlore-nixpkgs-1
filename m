From: "kjurl" <kjurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsemanage
Date: Mon, 30 Dec 2024 14:57:14 +0000
Message-ID: <369417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369417
X-GitHub-Login: kjurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *policycoreutils* (as seen from `noh`)

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7fzy78izx0d0cffjkk7v7chjby9vhcfh-libsemanage-3.7.tar.gz
source root is libsemanage-3.7
setting SOURCE_DATE_EPOCH to timestamp 1719415841 of file libsemanage-3.7/utils/semanage_migrate_store
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash PREFIX=\$\(out\) INCLUDEDIR=\$\(dev\)/include MAN3DIR=\$\(man\)/share/man/man3 MAN5DIR=\$\(man\)/share/man/man5 PYTHON=python PYPREFIX=python PYTHONLIBDIR=\$\(py\)/lib/python3.12/site-packages DEFAULT_SEMANAGE_CONF_LOCATION=\$\(out\)/etc/selinux/semanage.conf
make -C src all
make[1]: Entering directory '/build/libsemanage-3.7/src'
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o boolean_record.o boolean_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_active.o booleans_active.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_activedb.o booleans_activedb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_file.o booleans_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_local.o booleans_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_policy.o booleans_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o booleans_policydb.o booleans_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o compressed_file.o compressed_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o context_record.o context_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database.o database.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database_activedb.o database_activedb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database_file.o database_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database_join.o database_join.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database_llist.o database_llist.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o database_policydb.o database_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o debug.o debug.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o direct_api.o direct_api.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o fcontext_record.o fcontext_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o fcontexts_file.o fcontexts_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o fcontexts_local.o fcontexts_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o fcontexts_policy.o fcontexts_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o genhomedircon.o genhomedircon.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o handle.o handle.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibendport_record.o ibendport_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibendports_file.o ibendports_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibendports_local.o ibendports_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibendports_policy.o ibendports_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibendports_policydb.o ibendports_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibpkey_record.o ibpkey_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibpkeys_file.o ibpkeys_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibpkeys_local.o ibpkeys_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibpkeys_policy.o ibpkeys_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ibpkeys_policydb.o ibpkeys_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o iface_record.o iface_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o interfaces_file.o interfaces_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o interfaces_local.o interfaces_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o interfaces_policy.o interfaces_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o interfaces_policydb.o interfaces_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o modules.o modules.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o node_record.o node_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o nodes_file.o nodes_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o nodes_local.o nodes_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o nodes_policy.o nodes_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o nodes_policydb.o nodes_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o parse_utils.o parse_utils.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o policy_components.o policy_components.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o port_record.o port_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ports_file.o ports_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ports_local.o ports_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ports_policy.o ports_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o ports_policydb.o ports_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o semanage_store.o semanage_store.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o seuser_record.o seuser_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o seusers_file.o seusers_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o seusers_local.o seusers_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o seusers_policy.o seusers_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o sha256.o sha256.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o user_base_record.o user_base_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o user_extra_record.o user_extra_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o user_record.o user_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_base_file.o users_base_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_base_policydb.o users_base_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_extra_file.o users_extra_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_join.o users_join.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_local.o users_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o users_policy.o users_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o utilities.o utilities.c
bison -d -o conf-parse.c conf-parse.y
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o boolean_record.lo boolean_record.c
conf-parse.y:55.1-24: warning: deprecated directive: '%name-prefix "semanage_"', use '%define api.prefix {semanage_}' [-Wdeprecated]
   55 | %name-prefix "semanage_"
      | ^~~~~~~~~~~~~~~~~~~~~~~~
      | %define api.prefix {semanage_}
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_active.lo booleans_active.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_activedb.lo booleans_activedb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_file.lo booleans_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_local.lo booleans_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_policy.lo booleans_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o booleans_policydb.lo booleans_policydb.c
conf-parse.y: warning: fix-its can be applied.  Rerun with option '--update'. [-Wother]
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o compressed_file.lo compressed_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o context_record.lo context_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database.lo database.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database_activedb.lo database_activedb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database_file.lo database_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database_join.lo database_join.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database_llist.lo database_llist.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o database_policydb.lo database_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o debug.lo debug.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o direct_api.lo direct_api.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o fcontext_record.lo fcontext_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o fcontexts_file.lo fcontexts_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o fcontexts_local.lo fcontexts_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o fcontexts_policy.lo fcontexts_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o genhomedircon.lo genhomedircon.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o handle.lo handle.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibendport_record.lo ibendport_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibendports_file.lo ibendports_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibendports_local.lo ibendports_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibendports_policy.lo ibendports_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibendports_policydb.lo ibendports_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibpkey_record.lo ibpkey_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibpkeys_file.lo ibpkeys_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibpkeys_local.lo ibpkeys_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibpkeys_policy.lo ibpkeys_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ibpkeys_policydb.lo ibpkeys_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o iface_record.lo iface_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o interfaces_file.lo interfaces_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o interfaces_local.lo interfaces_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o interfaces_policy.lo interfaces_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o interfaces_policydb.lo interfaces_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o modules.lo modules.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o node_record.lo node_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o nodes_file.lo nodes_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o nodes_local.lo nodes_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o nodes_policy.lo nodes_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o nodes_policydb.lo nodes_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o parse_utils.lo parse_utils.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o policy_components.lo policy_components.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o port_record.lo port_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ports_file.lo ports_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ports_local.lo ports_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ports_policy.lo ports_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o ports_policydb.lo ports_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o semanage_store.lo semanage_store.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o seuser_record.lo seuser_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o seusers_file.lo seusers_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o seusers_local.lo seusers_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o seusers_policy.lo seusers_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o sha256.lo sha256.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o user_base_record.lo user_base_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o user_extra_record.lo user_extra_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o user_record.lo user_record.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_base_file.lo users_base_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_base_policydb.lo users_base_policydb.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_extra_file.lo users_extra_file.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_join.lo users_join.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_local.lo users_local.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o users_policy.lo users_policy.c
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o utilities.lo utilities.c
gcc -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o conf-parse.lo conf-parse.c
sed -e 's/@VERSION@/3.7/; s:@prefix@:/nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7:; s:@libdir@:/nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib:; s:@includedir@:/nix/store/82qk8a72iy4fp2r33z9634rq23mckjmw-libsemanage-3.7-dev/include:' < libsemanage.pc.in > libsemanage.pc
flex -s -o conf-scan.c conf-scan.l
gcc -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o conf-parse.o conf-parse.c
gcc -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -c -o conf-scan.o conf-scan.c
gcc -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -fPIC -DSHARED -c -o conf-scan.lo conf-scan.c
ar rcs libsemanage.a boolean_record.o booleans_active.o booleans_activedb.o booleans_file.o booleans_local.o booleans_policy.o booleans_policydb.o compressed_file.o context_record.o database.o database_activedb.o database_file.o database_join.o database_llist.o database_policydb.o debug.o direct_api.o fcontext_record.o fcontexts_file.o fcontexts_local.o fcontexts_policy.o genhomedircon.o handle.o ibendport_record.o ibendports_file.o ibendports_local.o ibendports_policy.o ibendports_policydb.o ibpkey_record.o ibpkeys_file.o ibpkeys_local.o ibpkeys_policy.o ibpkeys_policydb.o iface_record.o interfaces_file.o interfaces_local.o interfaces_policy.o interfaces_policydb.o modules.o node_record.o nodes_file.o nodes_local.o nodes_policy.o nodes_policydb.o parse_utils.o policy_components.o port_record.o ports_file.o ports_local.o ports_policy.o ports_policydb.o semanage_store.o seuser_record.o seusers_file.o seusers_local.o seusers_policy.o sha256.o user_base_record.o user_extra_record.o user_record.o users_base_file.o users_base_policydb.o users_extra_file.o users_join.o users_local.o users_policy.o utilities.o conf-scan.o conf-parse.o
ranlib libsemanage.a
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE  -shared -o libsemanage.so.2 boolean_record.lo booleans_active.lo booleans_activedb.lo booleans_file.lo booleans_local.lo booleans_policy.lo booleans_policydb.lo compressed_file.lo context_record.lo database.lo database_activedb.lo database_file.lo database_join.lo database_llist.lo database_policydb.lo debug.lo direct_api.lo fcontext_record.lo fcontexts_file.lo fcontexts_local.lo fcontexts_policy.lo genhomedircon.lo handle.lo ibendport_record.lo ibendports_file.lo ibendports_local.lo ibendports_policy.lo ibendports_policydb.lo ibpkey_record.lo ibpkeys_file.lo ibpkeys_local.lo ibpkeys_policy.lo ibpkeys_policydb.lo iface_record.lo interfaces_file.lo interfaces_local.lo interfaces_policy.lo interfaces_policydb.lo modules.lo node_record.lo nodes_file.lo nodes_local.lo nodes_policy.lo nodes_policydb.lo parse_utils.lo policy_components.lo port_record.lo ports_file.lo ports_local.lo ports_policy.lo ports_policydb.lo semanage_store.lo seuser_record.lo seusers_file.lo seusers_local.lo seusers_policy.lo sha256.lo user_base_record.lo user_extra_record.lo user_record.lo users_base_file.lo users_base_policydb.lo users_extra_file.lo users_join.lo users_local.lo users_policy.lo utilities.lo conf-scan.lo conf-parse.lo -lsepol -laudit -lselinux -lbz2 -Wl,-soname,libsemanage.so.2,--version-script=libsemanage.map,-z,defs
ln -sf libsemanage.so.2 libsemanage.so
make[1]: Leaving directory '/build/libsemanage-3.7/src'
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash PREFIX=\$\(out\) INCLUDEDIR=\$\(dev\)/include MAN3DIR=\$\(man\)/share/man/man3 MAN5DIR=\$\(man\)/share/man/man5 PYTHON=python PYPREFIX=python PYTHONLIBDIR=\$\(py\)/lib/python3.12/site-packages DEFAULT_SEMANAGE_CONF_LOCATION=\$\(out\)/etc/selinux/semanage.conf pkgconfigdir=/nix/store/82qk8a72iy4fp2r33z9634rq23mckjmw-libsemanage-3.7-dev/lib/pkgconfig m4datadir=/nix/store/82qk8a72iy4fp2r33z9634rq23mckjmw-libsemanage-3.7-dev/share/aclocal aclocaldir=/nix/store/82qk8a72iy4fp2r33z9634rq23mckjmw-libsemanage-3.7-dev/share/aclocal install install-pywrap
make -C include install
make -C src install-pywrap
make[1]: Entering directory '/build/libsemanage-3.7/include'
test -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/include/semanage || install -m 755 -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/include/semanage
install -m 644 semanage/boolean_record.h semanage/booleans_active.h semanage/booleans_local.h semanage/booleans_policy.h semanage/context_record.h semanage/debug.h semanage/fcontext_record.h semanage/fcontexts_local.h semanage/fcontexts_policy.h semanage/handle.h semanage/ibendport_record.h semanage/ibendports_local.h semanage/ibendports_policy.h semanage/ibpkey_record.h semanage/ibpkeys_local.h semanage/ibpkeys_policy.h semanage/iface_record.h semanage/interfaces_local.h semanage/interfaces_policy.h semanage/modules.h semanage/node_record.h semanage/nodes_local.h semanage/nodes_policy.h semanage/port_record.h semanage/ports_local.h semanage/ports_policy.h semanage/semanage.h semanage/seuser_record.h semanage/seusers_local.h semanage/seusers_policy.h semanage/user_record.h semanage/users_local.h semanage/users_policy.h /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/include/semanage
make[1]: Entering directory '/build/libsemanage-3.7/src'
swig -Wall -python -o semanageswig_wrap.c -outdir ./ semanageswig_python.i
make[1]: Leaving directory '/build/libsemanage-3.7/include'
make -C src install
make[1]: Entering directory '/build/libsemanage-3.7/src'
test -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib || install -m 755 -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib
install -m 644 libsemanage.a /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib
install -m 755 libsemanage.so.2 /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib
test -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib/pkgconfig || install -m 755 -d /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib/pkgconfig
install -m 644 libsemanage.pc /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib/pkgconfig
test -f /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/etc/selinux/semanage.conf || install -m 644 -D semanage.conf /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/etc/selinux/semanage.conf
cd /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/lib && ln -sf libsemanage.so.2 libsemanage.so
make[1]: Leaving directory '/build/libsemanage-3.7/src'
make -C man install
make[1]: Entering directory '/build/libsemanage-3.7/man'
mkdir -p /nix/store/syrpi3d0gc4ay87f1ibpxn8jkh4bklpq-libsemanage-3.7-man/share/man/man3
mkdir -p /nix/store/syrpi3d0gc4ay87f1ibpxn8jkh4bklpq-libsemanage-3.7-man/share/man/man5
install -m 644 man3/*.3 /nix/store/syrpi3d0gc4ay87f1ibpxn8jkh4bklpq-libsemanage-3.7-man/share/man/man3
install -m 644 man5/*.5 /nix/store/syrpi3d0gc4ay87f1ibpxn8jkh4bklpq-libsemanage-3.7-man/share/man/man5
for lang in  ; do \
	if [ -e ${lang}/man3 ] ; then \
		mkdir -p /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/share/man/${lang}/man3 ; \
		install -m 644 ${lang}/man3/*.3 /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/share/man/${lang}/man3 ; \
	fi ; \
	if [ -e ${lang}/man5 ] ; then \
		mkdir -p /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/share/man/${lang}/man5 ; \
		install -m 644 ${lang}/man5/*.5 /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/share/man/${lang}/man5 ; \
	fi ; \
done
make[1]: Leaving directory '/build/libsemanage-3.7/man'
make -C utils install
make[1]: Entering directory '/build/libsemanage-3.7/utils'
mkdir -p /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/libexec/selinux/
install -m 755 semanage_migrate_store /nix/store/5xc2824dyyjvw4f93lghjrpkppfc873l-libsemanage-3.7/libexec/selinux/
make[1]: Leaving directory '/build/libsemanage-3.7/utils'
gcc  -Werror -Wall -W -Wundef -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -fno-semantic-interposition -I../include -D_GNU_SOURCE -Wno-error -Wno-unused-but-set-variable -Wno-unused-variable -Wno-shadow -Wno-unused-parameter -Wno-missing-prototypes -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 -fPIC -DSHARED -c -o pythonsemanageswig_wrap.lo semanageswig_wrap.c

... (clipped as issue was too long)


      |                 [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:[m[K In function '[01m[K_wrap_semanage_node_clone[m[K':
[01m[Ksemanageswig_wrap.c:16793:17:[m[K [01;31m[Kerror: [m[Ktoo few arguments to function '[01m[KSWIG_Python_AppendOutput[m[K'
16793 |     resultobj = [01;31m[KSWIG_Python_AppendOutput[m[K(resultobj, SWIG_NewPointerObj(*arg3, SWIGTYPE_p_semanage_node, 0));
      |                 [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:[m[K In function '[01m[K_wrap_semanage_node_query_local[m[K':
[01m[Ksemanageswig_wrap.c:16943:17:[m[K [01;31m[Kerror: [m[Ktoo few arguments to function '[01m[KSWIG_Python_AppendOutput[m[K'
16943 |     resultobj = [01;31m[KSWIG_Python_AppendOutput[m[K(resultobj, SWIG_NewPointerObj(*arg3, SWIGTYPE_p_semanage_node, 0));
      |                 [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:[m[K In function '[01m[K_wrap_semanage_node_list_local[m[K':
[01m[Ksemanageswig_wrap.c:17123:21:[m[K [01;31m[Kerror: [m[Ktoo few arguments to function '[01m[KSWIG_Python_AppendOutput[m[K'
17123 |         resultobj = [01;31m[KSWIG_Python_AppendOutput[m[K(resultobj, plist);
      |                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:[m[K In function '[01m[K_wrap_semanage_node_query[m[K':
[01m[Ksemanageswig_wrap.c:17170:17:[m[K [01;31m[Kerror: [m[Ktoo few arguments to function '[01m[KSWIG_Python_AppendOutput[m[K'
17170 |     resultobj = [01;31m[KSWIG_Python_AppendOutput[m[K(resultobj, SWIG_NewPointerObj(*arg3, SWIGTYPE_p_semanage_node, 0));
      |                 [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:[m[K In function '[01m[K_wrap_semanage_node_list[m[K':
[01m[Ksemanageswig_wrap.c:17350:21:[m[K [01;31m[Kerror: [m[Ktoo few arguments to function '[01m[KSWIG_Python_AppendOutput[m[K'
17350 |         resultobj = [01;31m[KSWIG_Python_AppendOutput[m[K(resultobj, plist);
      |                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Ksemanageswig_wrap.c:1259:1:[m[K [01;36m[Knote: [m[Kdeclared here
 1259 | [01;36m[KSWIG_Python_AppendOutput[m[K(PyObject* result, PyObject* obj, int is_void) {
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
make[1]: *** [Makefile:77: pythonsemanageswig_wrap.lo] Error 1
make[1]: Leaving directory '/build/libsemanage-3.7/src'
make: *** [Makefile:20: install-pywrap] Error 2

```
## Additional context

## Metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369417
