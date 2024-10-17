From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvas-smb on Darwin
Date: Thu, 17 Oct 2024 13:53:01 +0000
Message-ID: <349285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349285
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *openvas-smb* on Darwin.

### Build log
```
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/auth_developer.c:33:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/build/samba/librpc/gen_ndr/ndr_samr.h:8:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr.h:314:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr_proto.h:63:8: error: unknown type name 'comparison_fn_t'
                                   comparison_fn_t _cmp_fn, BOOL _remove_tok);
                                   ^
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec.c:34:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/rpc/dcerpc.h:35:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr.h:314:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr_proto.h:63:8: error: unknown type name 'comparison_fn_t'
                                   comparison_fn_t _cmp_fn, BOOL _remove_tok);
                                   ^
2 warnings and 1 error generated.
2 warnings generated.
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/auth_sam_reply.c:33:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/build/samba/librpc/gen_ndr/ndr_netlogon.h:8:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr.h:314:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr_proto.h:63:8: error: unknown type name 'comparison_fn_t'
                                   comparison_fn_t _cmp_fn, BOOL _remove_tok);
                                   ^
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/auth_sam.c:31:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/build/samba/librpc/gen_ndr/ndr_netlogon.h:8:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr.h:314:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr_proto.h:63:8: error: unknown type name 'comparison_fn_t'
                                   comparison_fn_t _cmp_fn, BOOL _remove_tok);
                                   ^
2 warnings and 1 error generated.
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1372: samba/CMakeFiles/samba-static.dir/auth/auth_developer.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 warnings and 1 error generated.
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1400: samba/CMakeFiles/samba-static.dir/auth/auth_sam_reply.c.o] Error 1
[  5%] Building C object samba/CMakeFiles/samba-static.dir/auth/gensec/gensec_gssapi.c.o
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1498: samba/CMakeFiles/samba-static.dir/auth/gensec/gensec.c.o] Error 1
2 warnings and 1 error generated.
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1386: samba/CMakeFiles/samba-static.dir/auth/auth_sam.c.o] Error 1
2 warnings generated.
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/auth_winbind.c:34:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/nsswitch/winbind_client.h:5:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/nsswitch/winbind_nss_config.h:87:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/nsswitch/winbind_nss.h:47:10: fatal error: 'nss.h' file not found
#include <nss.h>
         ^~~~~~~
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_files.c:36:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/lib/replace/system/filesys.h:42:10: fatal error: 'sys/vfs.h' file not found
#include <sys/vfs.h>
         ^~~~~~~~~~~
2 warnings and 1 error generated.
2 warnings generated.
2 warnings generated.
In file included from make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1428: samba/CMakeFiles/samba-static.dir/auth/auth_winbind.c.o] Error 1
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:31:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/include/includes.h:30:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/lib/replace/replace.h:123:9: warning: 'strlcpy' macro redefined [-Wmacro-redefined]
#define strlcpy rep_strlcpy
        ^
/nix/store/kk9lnicm474vif1bmhf1268xzrn7z35f-libSystem-11.0.0/include/secure/_string.h:111:9: note: previous definition is here
#define strlcpy(dest, ...) \
        ^
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:31:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/include/includes.h:30:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/lib/replace/replace.h:128:9: warning: 'strlcat' macro redefined [-Wmacro-redefined]
#define strlcat rep_strlcat
        ^
/nix/store/kk9lnicm474vif1bmhf1268xzrn7z35f-libSystem-11.0.0/include/secure/_string.h:118:9: note: previous definition is here
#define strlcat(dest, ...) \
        ^
2 warnings and 1 error generated.
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1456: samba/CMakeFiles/samba-static.dir/auth/credentials/credentials_files.c.o] Error 1
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_krb5.c:102:10: warning: 'krb5_princ_realm' is deprecated: Use krb5_principal_get_realm instead [-Wdeprecated-declarations]
        realm = krb5_princ_realm(cred->ccache->smb_krb5_context->krb5_context, princ);
                ^
/nix/store/cf917qc1n993hr9i48ra9dxdx8a12s0p-heimdal-7.8.0-unstable-2024-09-10-dev/include/krb5-protos.h:6979:6: note: 'krb5_princ_realm' has been explicitly marked deprecated here
     KRB5_DEPRECATED_FUNCTION("Use krb5_principal_get_realm instead");
     ^
/nix/store/cf917qc1n993hr9i48ra9dxdx8a12s0p-heimdal-7.8.0-unstable-2024-09-10-dev/include/krb5-protos.h:18:52: note: expanded from macro 'KRB5_DEPRECATED_FUNCTION'
#define KRB5_DEPRECATED_FUNCTION(x) __attribute__((__deprecated__(x)))
                                                   ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_krb5.c:316:13: error: call to undeclared function 'gss_krb5_import_cred'; ISO C99 and later do not support implicit function de
clarations [-Wimplicit-function-declaration]
        maj_stat = gss_krb5_import_cred(&min_stat, ccache->ccache, NULL, NULL, 
                   ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_krb5.c:316:13: note: did you mean 'gss_import_cred'?
/private/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/include/heimdal/gssapi/gssapi.h:985:1: note: 'gss_import_cred' declared here
gss_import_cred(OM_uint32 * /* minor_status */,
^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_krb5.c:367:13: error: call to undeclared function 'gss_krb5_copy_ccache'; ISO C99 and later do not support implicit function de
clarations [-Wimplicit-function-declaration]
        maj_stat = gss_krb5_copy_ccache(&min_stat, 
                   ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/credentials/credentials_krb5.c:562:13: error: call to undeclared function 'gss_krb5_import_cred'; ISO C99 and later do not support implicit function de
clarations [-Wimplicit-function-declaration]
        maj_stat = gss_krb5_import_cred(&min_stat, NULL, princ, ktc->keytab, 
                   ^
3 warnings and 3 errors generated.
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:40:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/rpc/dcerpc.h:35:
In file included from /tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr.h:314:
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/librpc/ndr/libndr_proto.h:63:8: error: unknown type name 'comparison_fn_t'
                                   comparison_fn_t _cmp_fn, BOOL _remove_tok);
                                   ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:104:7: warning: passing 'const gss_OID_desc *' (aka 'const struct gss_OID_desc_struct *') to parameter of type 'gss_OID' (aka 's
truct gss_OID_desc_struct *') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers]
                           mech, &msg_ctx, &maj_error_message);
                           ^~~~
/nix/store/cf917qc1n993hr9i48ra9dxdx8a12s0p-heimdal-7.8.0-unstable-2024-09-10-dev/include/gssapi/gssapi.h:602:40: note: passing argument to parameter here
            const gss_OID /*mech_type*/,
                                       ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:106:7: warning: passing 'const gss_OID_desc *' (aka 'const struct gss_OID_desc_struct *') to parameter of type 'gss_OID' (aka 's
truct gss_OID_desc_struct *') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers]
                           mech, &msg_ctx, &min_error_message);
                           ^~~~
/nix/store/cf917qc1n993hr9i48ra9dxdx8a12s0p-heimdal-7.8.0-unstable-2024-09-10-dev/include/gssapi/gssapi.h:602:40: note: passing argument to parameter here
            const gss_OID /*mech_type*/,
                                       ^
/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/samba/auth/gensec/gensec_gssapi.c:205:8: warning: 'gsskrb5_set_send_to_kdc' is deprecated [-Wdeprecated-declarations]
        ret = gsskrb5_set_send_to_kdc(&send_to_kdc);
              ^
/private/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/include/heimdal/gssapi/gssapi_krb5.h:122:5: note: 'gsskrb5_set_send_to_kdc' has been explicitly marked deprecated here
    GSSKRB5_FUNCTION_DEPRECATED;
    ^
/private/tmp/nix-build-openvas-smb-22.5.6.drv-0/source/include/heimdal/gssapi/gssapi_krb5.h:49:52: note: expanded from macro 'GSSKRB5_FUNCTION_DEPRECATED'
#define GSSKRB5_FUNCTION_DEPRECATED __attribute__((deprecated))
                                                   ^
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1470: samba/CMakeFiles/samba-static.dir/auth/credentials/credentials_krb5.c.o] Error 1
5 warnings and 1 error generated.
make[2]: *** [samba/CMakeFiles/samba-static.dir/build.make:1512: samba/CMakeFiles/samba-static.dir/auth/gensec/gensec_gssapi.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:136: samba/CMakeFiles/samba-static.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
### Additional context

The `comparison_fn_t` error looks like something specific to non-glibc builds (the type is a GNU extension). `call to undeclared function 'gss_krb5_copy_ccache'` is probably an upstream issue with missing includes. Same for `fatal error: 'nss.h' file not found` and `fatal error: 'sys/vfs.h' file not found`.

### Notify maintainers

@mi-ael

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349285
