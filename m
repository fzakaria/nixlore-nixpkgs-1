From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Wed, 09 Jul 2025 09:33:35 +0000
Message-ID: <401737.c3051887138@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3051887138
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full failing build log below.

$ nix-store -l /nix/store/1g0sl6xv8rhayw630nw931ai5fmgvid0-perl5.40.0-SpamAssassin-4.0.1.drv
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mxf6rn9wzpyk3lym54pxh0b9wls3l1hf-Mail-SpamAssassin-4.0.1.tar.bz2
source root is Mail-SpamAssassin-4.0.1
setting SOURCE_DATE_EPOCH to timestamp 1711428865 of file "Mail-SpamAssassin-4.0.1/META.yml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/nrk88vrhfk265xqk4l9g65sc8xmn576g-satest-no-clean-path.patch
patching file t/SATest.pm
applying patch /nix/store/dq1nkdjpin6a58q5zay190kzllwdkyv1-sa_compile-use-perl5lib.patch
patching file t/sa_compile.t
Hunk #1 succeeded at 42 (offset 2 lines).
Hunk #2 succeeded at 88 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching ./build/mkrules...
patching ./build/convert_pods_to_doc...
patching ./build/sha512sum.pl...
patching ./build/check_dependencies...
patching ./build/parse-rules-for-masses...
patching ./build/sha256sum.pl...
patching ./build/preprocessor...
patching ./build/get_version...
patching ./spamd-apache2/bin/Spamd...
patching ./spamd-apache2/bin/Bench-spamd.pl...
patching ./spamd-apache2/bin/apache-spamd.pl...
patching ./spamd-apache2/t/TEST.PL...
patching ./spamd-apache2/t/30run.t...
patching ./spamd-apache2/Makefile.PL...
patching ./sa-update.raw...
patching ./sa-learn.raw...
patching ./sa-check_spamd.raw...
patching ./spamd/suse-ancient-rc-script.sh...
patching ./spamd/spamd.raw...
patching ./spamd/netbsd-rc-script.sh...
patching ./spamd/redhat-rc-script.sh...
patching ./spamd/solaris-rc-script.sh...
patching ./spamd/OSXStartup/SAspamd...
patching ./spamd/slackware-rc-script.sh...
patching ./t/sa_compile.t...
patching ./t/sa_compile.t.orig...
patching ./t/spamd_hup.t...
patching ./t/priorities_welcome_block.t...
patching ./t/reportheader.t...
patching ./t/date.t...
patching ./t/autolearn_force.t...
patching ./t/phishing.t...
patching ./t/cross_user_config_leak.t...
patching ./t/perlcritic.t...
patching ./t/debug.t...
patching ./t/spamd_client.t...
patching ./t/spamc_H.t...
patching ./t/trust_path.t...
patching ./t/db_awl_path.t...
patching ./t/spamd_maxsize.t...
patching ./t/spamd_sql_prefs.t...
patching ./t/relative_scores.t...
patching ./t/whitelist_to.t...
patching ./t/metadata.t...
patching ./t/SATest.pl...
patching ./t/sa_awl_welcome_block.t...
patching ./t/get_headers.t...
patching ./t/plugin.t...
patching ./t/timeout.t...
patching ./t/text_bad_ctype.t...
patching ./t/bayesdbm_flock.t...
patching ./t/uri.t...
patching ./t/spamd_stop.t...
patching ./t/spamc_optC.t...
patching ./t/spamd_ssl_z.t...
patching ./t/spamc_x_E_R.t...
patching ./t/whitelist_from.t...
patching ./t/header.t...
patching ./t/html_utf8.t...
patching ./t/basic_lint.t...
patching ./t/sa_txrep_welcomelist_out.t...
patching ./t/root_spamd.t...
patching ./t/spamd_unix.t...
patching ./t/welcomelist_from.t...
patching ./t/spamc_y.t...
patching ./t/razor2.t...
patching ./t/welcomelist_subject.t...
patching ./t/regexp_named_capture.t...
patching ./t/root_spamd_tell.t...
patching ./t/autolearn_force_fail.t...
patching ./t/relaycountry.t...
patching ./t/autolearn.t...
patching ./t/prefs_include.t...
patching ./t/recursion.t...
patching ./t/sql_based_whitelist.t...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./t/data/geodb/create_ipcc.sh...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./t/hashbl.t...
patching ./t/db_based_whitelist_ips.t...
patching ./t/priorities.t...
patching ./t/plugin_file.t...
patching ./t/re_base_extraction.t...
patching ./t/config_text.t...
patching ./t/root_spamd_tell_x_paranoid.t...
patching ./t/whitelist_subject.t...
patching ./t/perlcritic.pl...
patching ./t/lint_nocreate_prefs.t...
patching ./t/local_tests_only.t...
patching ./t/spamc_c.t...
patching ./t/cpp_comments_in_spamc.t...
patching ./t/plugin_priorities.t...
patching ./t/spf.t...
patching ./t/utf8.t...
patching ./t/sa_awl.t...
patching ./t/spamd_kill_restart.t...
patching ./t/root_spamd_tell_x.t...
patching ./t/gtube.t...
patching ./t/strip2.t...
patching ./t/uribl_domains_only.t...
patching ./t/stripmarkup.t...
patching ./t/rule_multiple.t...
patching ./t/uridetail.t...
patching ./t/askdns.t...
patching ./t/extracttext.t...
patching ./t/freemail_welcome_block.t...
patching ./t/cidrs.t...
patching ./t/sql_based_welcomelist.t...
patching ./t/mkrules_else.t...
patching ./t/wlbl_uri.t...
patching ./t/freemail.t...
patching ./t/header_utf8.t...
patching ./t/urilocalbl.t...
patching ./t/dnsbl_sc_meta.t...
patching ./t/util_wrap.t...
patching ./t/basic_obj_api.t...
patching ./t/spamd_maxchildren.t...
patching ./t/root_spamd_u_dcc.t...
patching ./t/pyzor.t...
patching ./t/strip_no_subject.t...
patching ./t/spamd_prefork_stress_2.t...
patching ./t/rule_names.t...
patching ./t/desc_wrap.t...
patching ./t/spamd_prefork_stress.t...
patching ./t/db_awl_perms_welcome_block.t...
patching ./t/basic_lint_without_sandbox.t...
patching ./t/spamd_allow_user_rules.t...
patching ./t/spamd_protocol_10.t...
patching ./t/html_colors.t...
patching ./t/whitelist_addrs.t...
patching ./t/dmarc.t...
patching ./t/uri_list.t...
patching ./t/spamd_symbols.t...
patching ./t/html_visibility.t...
patching ./t/stop_always_matching_regexps.t...
patching ./t/ip_addrs.t...
patching ./t/spamc.t...
patching ./t/mkrules.t...
patching ./t/basic_meta.t...
patching ./t/spamc_headers.t...
patching ./t/idn_dots.t...
patching ./t/shortcircuit.t...
patching ./t/root_spamd_tell_paranoid.t...
patching ./t/spamc_B.t...
patching ./t/bayesbdb.t...
patching ./t/spamc_optL.t...
patching ./t/spamd_unix_and_tcp.t...
patching ./t/config_tree_recurse.t...
patching ./t/db_based_whitelist.t...
patching ./t/root_spamd_virtual.t...
patching ./t/spamd_report.t...
patching ./t/spamd_port.t...
patching ./t/recips.t...
patching ./t/all_modules.t...
patching ./t/spamd_syslog.t...
patching ./t/dcc.t...
patching ./t/podchecker.t...
patching ./t/authres.t...
patching ./t/lang_lint.t...
patching ./t/bayessql.t...
patching ./t/spamc_x_e.t...
patching ./t/tainted_msg.t...
patching ./t/rule_types.t...
patching ./t/spamc_E.t...
patching ./t/db_awl_perms.t...
patching ./t/spamc_bug6176.t...
patching ./t/bayessdbm_seen_delete.t...
patching ./t/basic_lint_without_plugins.t...
patching ./t/bayessdbm.t...
patching ./t/spamd_plugin.t...
patching ./t/spamd_kill_restart_rr.t...
patching ./t/memory_cycles.t...
patching ./t/arc.t...
patching ./t/sa_check_spamd.t...
patching ./t/uribl_ips_only.t...
patching ./t/if_else.t...
patching ./t/spamd_utf8.t...
patching ./t/welcomelist_addrs.t...
patching ./t/dkim.t...
patching ./t/body_mod.t...
patching ./t/spamd_prefork_stress_3.t...
patching ./t/sha1.t...
patching ./t/get_all_headers.t...
patching ./t/spamd_ssl.t...
patching ./t/spamd_prefork_stress_4.t...
patching ./t/db_based_welcomelist_ips.t...
patching ./t/spamc_l.t...
patching ./t/mimeparse.t...
patching ./t/missing_hb_separator.t...
patching ./t/blocklist_autolearn.t...
patching ./t/sa_txrep.t...
patching ./t/recreate.t...
patching ./t/uri_text.t...
patching ./t/decodeshorturl.t...
patching ./t/basic_meta2.t...
patching ./t/if_can.t...
patching ./t/spamd_parallel.t...
patching ./t/shortcircuit_before_dns.t...
patching ./t/spamd.t...
patching ./t/uri_html.t...
patching ./t/uribl_all_types.t...
patching ./t/uribl.t...
patching ./t/blacklist_autolearn.t...
patching ./t/dnsbl_subtests.t...
patching ./t/config_errs.t...
patching ./t/spamc_z.t...
patching ./t/html_obfu.t...
patching ./t/mimeheader.t...
patching ./t/ifversion.t...
patching ./t/enable_compat.t...
patching ./t/regexp_valid.t...
patching ./t/spam.t...
patching ./t/spf_welcome_block.t...
patching ./t/spamc_c_stdout_closed.t...
patching ./t/dnsplatform.t...
patching ./t/reuse.t...
patching ./t/root_spamd_x_u.t...
patching ./t/report_safe.t...
patching ./t/reportheader_8bit.t...
patching ./t/body_str.t...
patching ./t/spamd_ssl_accept_fail.t...
patching ./t/spamc_cf.t...
patching ./t/spamd_user_rules_leak.t...
patching ./t/sa_txrep_sql.t...
patching ./t/check_implemented.t...
patching ./t/lang_pl_tests.t...
patching ./t/spamd_whitelist_leak.t...
patching ./t/rcvd_parser.t...
patching ./t/olevbmacro.t...
patching ./t/uri_saferedirect.t...
patching ./t/bayesdbm.t...
patching ./t/originating_ip_hdr.t...
patching ./t/spamd_report_ifspam.t...
patching ./t/line_endings.t...
patching ./t/spamd_ldap.t...
patching ./t/fromnamespoof.t...
patching ./t/pdfinfo.t...
patching ./t/basic_lint_net.t...
patching ./t/root_spamd_u.t...
patching ./t/db_awl_path_welcome_block.t...
patching ./t/root_spamd_x.t...
patching ./t/db_based_welcomelist.t...
patching ./t/dnsbl.t...
patching ./t/welcomelist_to.t...
patching ./t/nonspam.t...
patching ./t/spamd_welcomelist_leak.t...
patching ./t/root_spamd_x_paranoid.t...
/nix/store/380ibq4l01y2bphpsdxp5q9w5szmj3y1-builder.sh: line 15: warning: command substitution: ignored null byte in input
patching ./sa-awl.raw...
patching ./sa-compile.raw...
patching ./Makefile.PL...
patching ./spamassassin.raw...
patching ./spamc/configure.pl...
patching ./spamc/configure...
patching ./spamc/version.h.pl...
What email address or URL should be used in the suspected-spam report
text for users who want more information on your filter installation?
(In particular, ISPs should change this to a local Postmaster contact)
default text: [the administrator of that system] the administrator of that system

NOTE: settings for "make test" are now controlled using "t/config.dist". 
See that file if you wish to customize what tests are run, and how.

checking module dependencies and their versions...

***************************************************************************
NOTE: the optional Net::LibIDN module is not installed.

  Provides mapping between Internationalized Domain Names (IDN) in
  Unicode and ASCII-compatible encoding (ACE) for use in DNS and comparisions.
  The module is optional, but without it Unicode IDN names found in mail will
  not be suitable for DNS queries and welcome/blocklisting.


***************************************************************************
NOTE: the optional IP::Country::DB_File module is not installed.

  Used by the RelayCountry plugin (not enabled by default) to
  determine the domain country codes of each relay in the path of an email. 
  Also used by the URILocalBL plugin (not enabled by default) to provide
  Country code based filtering.


***************************************************************************
NOTE: the optional IO::Socket::INET6 module is not installed.

  This module is a deprecated alternative to IO::Socket::IP.
  Spamd, as well some underlying modules, will fall back to using
  IO::Socket::INET6 if IO::Socket::IP is unavailable. One or the other
  module is required to support IPv6 (e.g. in spamd/spamc protocol,
  for DNS lookups or in plugins like DCC). Some plugins or underlying
  modules may still require IO::Socket::INET6 for IPv6 support even
  if IO::Socket::IP is available.


***************************************************************************
NOTE: the optional Net::Patricia module is not installed,
minimum required version is 1.16.

  If this module is available, it will be used for IP address
  lookups in tables internal_networks, trusted_networks, msa_networks and
  uri_local_cidr.  Recommended when a number of entries in these tables is
  large, i.e.  in hundreds or thousands.  However, in case of overlapping
  (or conflicting) networks in these tables, lookup results may differ as
  Net::Patricia finds a tightest-matching entry, while a sequential
  NetAddr::IP search finds a first-matching entry.  So when overlapping
  network ranges are given, specifying more specific subnets (longest
  netmask) first, followed by wider subnets ensures predictable results.


***************************************************************************
NOTE: the optional BSD::Resource module is not installed.

  BSD::Resource provides BSD process resource limit and priority 
  functions.  It is used by the optional ResourceLimits Plugin.


***************************************************************************
NOTE: the optional IO::String module is not installed.

  IO::String emulates file interface for in-core strings.
  It is used by the optional OLEVBMacro Plugin.


***************************************************************************
NOTE: the optional Devel::Cycle module is not installed.

  Devel::Cycle is used in make test in tests that will be harmelessly
  skipped if it is not available

checking binary dependencies and their versions...

***************************************************************************
NOTE: the optional gpg binary is not installed,
recommended version is 1.0.6 or higher.

  The "sa-update" program requires this executable to verify  
  encryption signatures.  It is not recommended, but you can use 
  "sa-update" with the --no-gpg to skip the verification. 


***************************************************************************
NOTE: the optional wget binary is not installed,
recommended version is 1.8.2 or higher.

   Sa-update will use curl, wget or fetch to download updates.  
   Because perl module LWP does not support IPv6, sa-update as of
   3.4.0 will use these standard programs to download rule updates
   leaving LWP as a fallback if none of the programs are found.

   *IMPORTANT NOTE*: You only need one of these programs 
       It's only a concern if you are warned about all 3 
       i.e. (curl, wget & fetch) missing

dependency check complete...

optional module missing: Net::LibIDN
optional module missing: IP::Country::DB_File
optional module missing: IO::Socket::INET6
optional module missing: Net::Patricia
optional module missing: BSD::Resource
optional module missing: IO::String
optional module missing: Devel::Cycle
optional binary missing or nonfunctional: gpg
optional binary missing or nonfunctional: wget

warning: some functionality may not be available,
please read the above report before continuing!

Checking if your kit is complete...
Looks good
Warning: prerequisite Perl::Critic::Policy::Perlsecret 0 not found.
Warning: prerequisite Perl::Critic::Policy::TestingAndDebugging::ProhibitNoStrict 0 not found.
'LOCALSTATEDIR' is not a known MakeMaker parameter name.
'SYSCONFDIR' is not a known MakeMaker parameter name.
Generating a Unix-style Makefile
Writing Makefile for Mail::SpamAssassin
Writing MYMETA.yml and MYMETA.json
Makefile written by ExtUtils::MakeMaker 7.70
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash PERL_BIN=/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl ENABLE_SSL=yes
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/DBBasedAddrList.pm >blib/lib/Mail/SpamAssassin/DBBasedAddrList.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/SQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/SQL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/SQL.pm >blib/lib/Mail/SpamAssassin/Conf/SQL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/SDBM.pm >blib/lib/Mail/SpamAssassin/BayesStore/SDBM.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker.pm >blib/lib/Mail/SpamAssassin/Locker.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AICache.pm >blib/lib/Mail/SpamAssassin/AICache.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/LDAP.pm >blib/lib/Mail/SpamAssassin/Conf/LDAP.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/ArchiveIterator.pm >blib/lib/Mail/SpamAssassin/ArchiveIterator.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Dns.pm >blib/lib/Mail/SpamAssassin/Dns.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/DBM.pm >blib/lib/Mail/SpamAssassin/BayesStore/DBM.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AutoWelcomelist.pm >blib/lib/Mail/SpamAssassin/AutoWelcomelist.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes/CombineChi.pm >blib/lib/Mail/SpamAssassin/Bayes/CombineChi.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Client.pm >blib/lib/Mail/SpamAssassin/Client.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/DnsResolver.pm >blib/lib/Mail/SpamAssassin/DnsResolver.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/BDB.pm >blib/lib/Mail/SpamAssassin/BayesStore/BDB.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/MySQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/MySQL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/HTML.pm >blib/lib/Mail/SpamAssassin/HTML.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf.pm >blib/lib/Mail/SpamAssassin/Conf.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Constants.pm >blib/lib/Mail/SpamAssassin/Constants.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes.pm >blib/lib/Mail/SpamAssassin/Bayes.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/AsyncLoop.pm >blib/lib/Mail/SpamAssassin/AsyncLoop.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Bayes/CombineNaiveBayes.pm >blib/lib/Mail/SpamAssassin/Bayes/CombineNaiveBayes.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore.pm >blib/lib/Mail/SpamAssassin/BayesStore.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/Flock.pm >blib/lib/Mail/SpamAssassin/Locker/Flock.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/Redis.pm >blib/lib/Mail/SpamAssassin/BayesStore/Redis.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/BayesStore/PgSQL.pm >blib/lib/Mail/SpamAssassin/BayesStore/PgSQL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locales.pm >blib/lib/Mail/SpamAssassin/Locales.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Conf/Parser.pm >blib/lib/Mail/SpamAssassin/Conf/Parser.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/GeoDB.pm >blib/lib/Mail/SpamAssassin/GeoDB.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/UnixNFSSafe.pm >blib/lib/Mail/SpamAssassin/Locker/UnixNFSSafe.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin.pm >blib/lib/Mail/SpamAssassin.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message.pm >blib/lib/Mail/SpamAssassin/Message.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/Stderr.pm >blib/lib/Mail/SpamAssassin/Logger/Stderr.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Metadata/Received.pm >blib/lib/Mail/SpamAssassin/Message/Metadata/Received.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/MailingList.pm >blib/lib/Mail/SpamAssassin/MailingList.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin.pm >blib/lib/Mail/SpamAssassin/Plugin.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ASN.pm >blib/lib/Mail/SpamAssassin/Plugin/ASN.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DKIM.pm >blib/lib/Mail/SpamAssassin/Plugin/DKIM.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Bayes.pm >blib/lib/Mail/SpamAssassin/Plugin/Bayes.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Metadata.pm >blib/lib/Mail/SpamAssassin/Message/Metadata.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Check.pm >blib/lib/Mail/SpamAssassin/Plugin/Check.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger.pm >blib/lib/Mail/SpamAssassin/Logger.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/File.pm >blib/lib/Mail/SpamAssassin/Logger/File.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PerMsgStatus.pm >blib/lib/Mail/SpamAssassin/PerMsgStatus.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Locker/Win32.pm >blib/lib/Mail/SpamAssassin/Locker/Win32.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/BodyEval.pm >blib/lib/Mail/SpamAssassin/Plugin/BodyEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AWL.pm >blib/lib/Mail/SpamAssassin/Plugin/AWL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AutoLearnThreshold.pm >blib/lib/Mail/SpamAssassin/Plugin/AutoLearnThreshold.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/BodyRuleBaseExtractor.pm >blib/lib/Mail/SpamAssassin/Plugin/BodyRuleBaseExtractor.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AuthRes.pm >blib/lib/Mail/SpamAssassin/Plugin/AuthRes.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DMARC.pm >blib/lib/Mail/SpamAssassin/Plugin/DMARC.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DCC.pm >blib/lib/Mail/SpamAssassin/Plugin/DCC.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/NetSet.pm >blib/lib/Mail/SpamAssassin/NetSet.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AntiVirus.pm >blib/lib/Mail/SpamAssassin/Plugin/AntiVirus.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PerMsgLearner.pm >blib/lib/Mail/SpamAssassin/PerMsgLearner.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AskDNS.pm >blib/lib/Mail/SpamAssassin/Plugin/AskDNS.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Message/Node.pm >blib/lib/Mail/SpamAssassin/Message/Node.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/AccessDB.pm >blib/lib/Mail/SpamAssassin/Plugin/AccessDB.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Logger/Syslog.pm >blib/lib/Mail/SpamAssassin/Logger/Syslog.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PersistentAddrList.pm >blib/lib/Mail/SpamAssassin/PersistentAddrList.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ExtractText.pm >blib/lib/Mail/SpamAssassin/Plugin/ExtractText.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ResourceLimits.pm >blib/lib/Mail/SpamAssassin/Plugin/ResourceLimits.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/RelayEval.pm >blib/lib/Mail/SpamAssassin/Plugin/RelayEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/RelayCountry.pm >blib/lib/Mail/SpamAssassin/Plugin/RelayCountry.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HTMLEval.pm >blib/lib/Mail/SpamAssassin/Plugin/HTMLEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/MIMEEval.pm >blib/lib/Mail/SpamAssassin/Plugin/MIMEEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/FromNameSpoof.pm >blib/lib/Mail/SpamAssassin/Plugin/FromNameSpoof.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Phishing.pm >blib/lib/Mail/SpamAssassin/Plugin/Phishing.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/PDFInfo.pm >blib/lib/Mail/SpamAssassin/Plugin/PDFInfo.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/MIMEHeader.pm >blib/lib/Mail/SpamAssassin/Plugin/MIMEHeader.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HashBL.pm >blib/lib/Mail/SpamAssassin/Plugin/HashBL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Reuse.pm >blib/lib/Mail/SpamAssassin/Plugin/Reuse.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/OneLineBodyRuleType.pm >blib/lib/Mail/SpamAssassin/Plugin/OneLineBodyRuleType.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Shortcircuit.pm >blib/lib/Mail/SpamAssassin/Plugin/Shortcircuit.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Pyzor.pm >blib/lib/Mail/SpamAssassin/Plugin/Pyzor.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DNSEval.pm >blib/lib/Mail/SpamAssassin/Plugin/DNSEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/SpamCop.pm >blib/lib/Mail/SpamAssassin/Plugin/SpamCop.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Rule2XSBody.pm >blib/lib/Mail/SpamAssassin/Plugin/Rule2XSBody.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ImageInfo.pm >blib/lib/Mail/SpamAssassin/Plugin/ImageInfo.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/PhishTag.pm >blib/lib/Mail/SpamAssassin/Plugin/PhishTag.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HeaderEval.pm >blib/lib/Mail/SpamAssassin/Plugin/HeaderEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/ReplaceTags.pm >blib/lib/Mail/SpamAssassin/Plugin/ReplaceTags.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/OLEVBMacro.pm >blib/lib/Mail/SpamAssassin/Plugin/OLEVBMacro.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/DecodeShortURLs.pm >blib/lib/Mail/SpamAssassin/Plugin/DecodeShortURLs.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/SPF.pm >blib/lib/Mail/SpamAssassin/Plugin/SPF.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/FreeMail.pm >blib/lib/Mail/SpamAssassin/Plugin/FreeMail.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/HTTPSMismatch.pm >blib/lib/Mail/SpamAssassin/Plugin/HTTPSMismatch.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Razor2.pm >blib/lib/Mail/SpamAssassin/Plugin/Razor2.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/PluginHandler.pm >blib/lib/Mail/SpamAssassin/PluginHandler.pm
cp lib/spamassassin-run.pod blib/lib/spamassassin-run.pod
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIDNSBL.pm >blib/lib/Mail/SpamAssassin/Plugin/URIDNSBL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/Progress.pm >blib/lib/Mail/SpamAssassin/Util/Progress.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/DependencyInfo.pm >blib/lib/Mail/SpamAssassin/Util/DependencyInfo.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest/StripHtml.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest/StripHtml.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Reporter.pm >blib/lib/Mail/SpamAssassin/Reporter.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/RegistryBoundaries.pm >blib/lib/Mail/SpamAssassin/RegistryBoundaries.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SQLBasedAddrList.pm >blib/lib/Mail/SpamAssassin/SQLBasedAddrList.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/TextCat.pm >blib/lib/Mail/SpamAssassin/Plugin/TextCat.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/TieOneStringHash.pm >blib/lib/Mail/SpamAssassin/Util/TieOneStringHash.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URILocalBL.pm >blib/lib/Mail/SpamAssassin/Plugin/URILocalBL.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Client.pm >blib/lib/Mail/SpamAssassin/Pyzor/Client.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIDetail.pm >blib/lib/Mail/SpamAssassin/Plugin/URIDetail.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/WelcomeListSubject.pm >blib/lib/Mail/SpamAssassin/Plugin/WelcomeListSubject.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/ScopedTimer.pm >blib/lib/Mail/SpamAssassin/Util/ScopedTimer.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SpamdForkScaling.pm >blib/lib/Mail/SpamAssassin/SpamdForkScaling.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/VBounce.pm >blib/lib/Mail/SpamAssassin/Plugin/VBounce.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/TxRep.pm >blib/lib/Mail/SpamAssassin/Plugin/TxRep.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util/TinyRedis.pm >blib/lib/Mail/SpamAssassin/Util/TinyRedis.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor/Digest/Pieces.pm >blib/lib/Mail/SpamAssassin/Pyzor/Digest/Pieces.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Util.pm >blib/lib/Mail/SpamAssassin/Util.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/Test.pm >blib/lib/Mail/SpamAssassin/Plugin/Test.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/SubProcBackChannel.pm >blib/lib/Mail/SpamAssassin/SubProcBackChannel.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/WLBLEval.pm >blib/lib/Mail/SpamAssassin/Plugin/WLBLEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Timeout.pm >blib/lib/Mail/SpamAssassin/Timeout.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Plugin/URIEval.pm >blib/lib/Mail/SpamAssassin/Plugin/URIEval.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor -Mconditional -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" <lib/Mail/SpamAssassin/Pyzor.pm >blib/lib/Mail/SpamAssassin/Pyzor.pm
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-awl.raw -osa-awl
cp sa-awl blib/script/sa-awl
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-awl
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-check_spamd.raw -osa-check_spamd
cp sa-check_spamd blib/script/sa-check_spamd
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-check_spamd
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-compile.raw -osa-compile
cp sa-compile blib/script/sa-compile
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-compile
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-learn.raw -osa-learn
cp sa-learn blib/script/sa-learn
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-learn
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" build/mkrules --exit_on_no_src --src rulesrc --out rules --manifest MANIFEST --manifestskip MANIFEST.SKIP
no source directory found: exiting
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-update.raw -osa-update
cp sa-update blib/script/sa-update
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-update
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -ispamassassin.raw -ospamassassin
cp spamassassin blib/script/spamassassin
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamassassin
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl spamc/configure.pl --prefix="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" --sysconfdir="/etc/mail/spamassassin" --datadir="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" --enable-ssl="yes"
cd spamc
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl version.h.pl
version.h.pl: creating version.h
./configure --prefix=/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1 --sysconfdir=/etc/mail/spamassassin --datadir=/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin --enable-ssl=yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for grep that handles long lines and -e... /nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/bc6zxzjnkjp4r9nhz5imy3cypvdh6r4n-gnugrep-3.12/bin/grep -E
checking for sys/time.h... yes
checking for syslog.h... yes
checking for unistd.h... (cached) yes
checking for errno.h... yes
checking for sys/errno.h... yes
checking for time.h... yes
checking for sysexits.h... yes
checking for sys/socket.h... yes
checking for netdb.h... yes
checking for netinet/in.h... yes
checking for pwd.h... yes
checking for signal.h... yes
checking for openssl/crypto.h... yes
checking for zlib.h... yes
checking for an ANSI C-conforming const... yes
checking for off_t... yes
checking for pid_t... yes
checking how to run the C preprocessor... gcc -E
checking for uid_t in sys/types.h... yes
checking for size_t... yes
checking for SHUT_RD... yes
checking for socket in -lsocket... no
checking for CRYPTO_malloc in -lcrypto... yes
checking for SSL_CTX_free in -lssl... yes
checking for connect in -linet... no
checking for t_accept in -lnsl... no
checking for deflate in -lz... yes
checking for dlopen in -ldl... yes
checking for socket... yes
checking for strdup... yes
checking for strtod... yes
checking for strtol... yes
checking for snprintf... yes
checking for shutdown... yes
checking for h_errno... yes
checking for in_addr_t... yes
checking for INADDR_NONE... yes
checking for EX__MAX... yes
checking for EAI_ADDRFAMILY... no
checking for EAI_SYSTEM... (cached) no
checking for EAI_NODATA... (cached) no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating spamc.h
config.status: creating config.h
make -f spamc/Makefile spamc/spamc
make[1]: Entering directory '/build/Mail-SpamAssassin-4.0.1'
gcc -DSPAMC_SSL -g -O2 spamc/spamc.c spamc/getopt.c spamc/libspamc.c spamc/utils.c \
	-o spamc/spamc  -lssl -lcrypto  -ldl -lz 
[01m[Kspamc/libspamc.c:[m[K In function '[01m[Klibspamc_log[m[K':
[01m[Kspamc/libspamc.c:2384:16:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 2384 |         (void) [01;35m[Kwrite (2, buf, len)[m[K;
      |                [01;35m[K^~~~~~~~~~~~~~~~~~~[m[K
make[1]: Leaving directory '/build/Mail-SpamAssassin-4.0.1'
cp spamc/spamc blib/script/spamc
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamc
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -ispamd/spamd.raw -ospamd/spamd
cp spamd/spamd blib/script/spamd
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/spamd
Manifying 9 pod documents
Manifying 28 pod documents
Manifying 25 pod documents
Manifying 25 pod documents
Manifying 10 pod documents
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
substituteStream() in derivation perl5.40.0-SpamAssassin-4.0.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 't/spamc_x_e.t')
check flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash PERL_BIN=/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl ENABLE_SSL=yes VERBOSE=y TEST_FILES=\$\(shell\ find\ t\ -name\ \*.t\ -not\ -name\ spamd_ssl_accept_fail.t\) test
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" build/mkrules --exit_on_no_src --src rulesrc --out rules --manifest MANIFEST --manifestskip MANIFEST.SKIP
no source directory found: exiting
/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl build/preprocessor  -Mvars -DVERSION="4.000001" -DPREFIX="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1" -DDEF_RULES_DIR="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/share/spamassassin" -DLOCAL_RULES_DIR="/etc/mail/spamassassin" -DLOCAL_STATE_DIR="/var/lib/spamassassin" -DINSTALLSITELIB="/nix/store/vsjd326ha6jv2vzncgsrky7h4vlbbbhi-perl5.40.0-SpamAssassin-4.0.1/lib/perl5/site_perl/5.40.0" -DCONTACT_ADDRESS="the administrator of that system" -DRE2C_BIN="re2c" -Msharpbang -Mconditional -DPERL_BIN="/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -DPERL_WARN="" -DPERL_TAINT="" -m755 -isa-update.raw -osa-update
cp sa-update blib/script/sa-update
"/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/sa-update
PERL_DL_NONLAZY=1 "/nix/store/gy10hw004rl2xfbfq41vnw0yb1w8rvbl-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/root_spamd_x_paranoid.t t/spamd_welcomelist_leak.t t/nonspam.t t/welcomelist_to.t t/dnsbl.t t/db_based_welcomelist.t t/root_spamd_x.t t/db_awl_path_welcome_block.t t/root_spamd_u.t t/basic_lint_net.t t/pdfinfo.t t/fromnamespoof.t t/spamd_ldap.t t/line_endings.t t/spamd_report_ifspam.t t/originating_ip_hdr.t t/bayesdbm.t t/uri_saferedirect.t t/olevbmacro.t t/rcvd_parser.t t/spamd_whitelist_leak.t t/lang_pl_tests.t t/check_implemented.t t/sa_txrep_sql.t t/spamd_user_rules_leak.t t/spamc_cf.t t/body_str.t t/reportheader_8bit.t t/report_safe.t t/root_spamd_x_u.t t/reuse.t t/dnsplatform.t t/spamc_c_stdout_closed.t t/spf_welcome_block.t t/spam.t t/regexp_valid.t t/enable_compat.t t/ifversion.t t/mimeheader.t t/html_obfu.t t/spamc_z.t t/config_errs.t t/dnsbl_subtests.t t/blacklist_autolearn.t t/uribl.t t/uribl_all_types.t t/uri_html.t t/spamd.t t/shortcircuit_before_dns.t t/spamd_parallel.t t/if_can.t t/basic_meta2.t t/decodeshorturl.t t/uri_text.t t/recreate.t t/sa_txrep.t t/blocklist_autolearn.t t/missing_hb_separator.t t/mimeparse.t t/spamc_l.t t/db_based_welcomelist_ips.t t/spamd_prefork_stress_4.t t/spamd_ssl.t t/get_all_headers.t t/sha1.t t/spamd_prefork_stress_3.t t/body_mod.t t/dkim.t t/welcomelist_addrs.t t/spamd_utf8.t t/if_else.t t/uribl_ips_only.t t/sa_check_spamd.t t/arc.t t/memory_cycles.t t/spamd_kill_restart_rr.t t/spamd_plugin.t t/bayessdbm.t t/basic_lint_without_plugins.t t/bayessdbm_seen_delete.t t/spamc_bug6176.t t/db_awl_perms.t t/spamc_E.t t/rule_types.t t/tainted_msg.t t/spamc_x_e.t t/bayessql.t t/lang_lint.t t/authres.t t/podchecker.t t/dcc.t t/spamd_syslog.t t/all_modules.t t/recips.t t/spamd_port.t t/spamd_report.t t/root_spamd_virtual.t t/db_based_whitelist.t t/config_tree_recurse.t t/spamd_unix_and_tcp.t t/spamc_optL.t t/bayesbdb.t t/spamc_B.t t/root_spamd_tell_paranoid.t t/shortcircuit.t t/idn_dots.t t/spamc_headers.t t/basic_meta.t t/mkrules.t t/spamc.t t/ip_addrs.t t/stop_always_matching_regexps.t t/html_visibility.t t/spamd_symbols.t t/uri_list.t t/dmarc.t t/whitelist_addrs.t t/html_colors.t t/spamd_protocol_10.t t/spamd_allow_user_rules.t t/basic_lint_without_sandbox.t t/db_awl_perms_welcome_block.t t/spamd_prefork_stress.t t/desc_wrap.t t/rule_names.t t/spamd_prefork_stress_2.t t/strip_no_subject.t t/pyzor.t t/root_spamd_u_dcc.t t/spamd_maxchildren.t t/basic_obj_api.t t/util_wrap.t t/dnsbl_sc_meta.t t/urilocalbl.t t/header_utf8.t t/freemail.t t/wlbl_uri.t t/mkrules_else.t t/sql_based_welcomelist.t t/cidrs.t t/freemail_welcome_block.t t/extracttext.t t/askdns.t t/uridetail.t t/rule_multiple.t t/stripmarkup.t t/uribl_domains_only.t t/strip2.t t/gtube.t t/root_spamd_tell_x.t t/spamd_kill_restart.t t/sa_awl.t t/utf8.t t/spf.t t/plugin_priorities.t t/cpp_comments_in_spamc.t t/spamc_c.t t/local_tests_only.t t/lint_nocreate_prefs.t t/whitelist_subject.t t/root_spamd_tell_x_paranoid.t t/config_text.t t/re_base_extraction.t t/plugin_file.t t/priorities.t t/db_based_whitelist_ips.t t/hashbl.t t/sql_based_whitelist.t t/recursion.t t/prefs_include.t t/autolearn.t t/relaycountry.t t/autolearn_force_fail.t t/root_spamd_tell.t t/regexp_named_capture.t t/welcomelist_subject.t t/razor2.t t/spamc_y.t t/welcomelist_from.t t/spamd_unix.t t/root_spamd.t t/sa_txrep_welcomelist_out.t t/basic_lint.t t/html_utf8.t t/header.t t/whitelist_from.t t/spamc_x_E_R.t t/spamd_ssl_z.t t/spamc_optC.t t/spamd_stop.t t/uri.t t/bayesdbm_flock.t t/text_bad_ctype.t t/timeout.t t/plugin.t t/get_headers.t t/sa_awl_welcome_block.t t/metadata.t t/whitelist_to.t t/relative_scores.t t/spamd_sql_prefs.t t/spamd_maxsize.t t/db_awl_path.t t/trust_path.t t/spamc_H.t t/spamd_client.t t/debug.t t/perlcritic.t t/cross_user_config_leak.t t/phishing.t t/autolearn_force.t t/date.t t/reportheader.t t/priorities_welcome_block.t t/spamd_hup.t t/sa_compile.t

===(       1;0  0/?  0/2  0/?  0/?  1/3  0/?  0/?  0/?  0/?  0/?... )===
                                                                        

t/basic_lint_net.t ................ skipped: Net tests disabled

===(       1;0  0/6  0/2  0/?  1/3  0/?  0/?  0/?  0/?  0/?  0/?... )===
===(       2;0  0/6  0/2  1/4  1/3  0/?  0/?  0/?  0/?  0/?  0/?... )===
                                                                        

t/basic_lint_without_plugins.t .... ok

===(       5;0  0/6  0/2  1/3  0/?  0/?  0/?  0/?  0/?  0/?  0/?... )===
===(       6;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===
                                                                        

t/html_visibility.t ............... ok

===(      23;0  0/6  0/2  1/3  0/?    0/120  0/4   0/28  0/9  0/... )===
===(      24;0  0/6  0/2  1/3  0/?    0/120  0/4   1/28  0/9  0/... )===
                                                                        

t/html_colors.t ................... ok

===(      51;0  0/6  0/2  1/3  0/?    0/120  0/4  0/9  0/2   0/1... )===
===(      52;1  0/6  0/2  1/3  1/2    0/120  0/4  0/9  0/2   0/1... )===
                                                                        

t/basic_meta.t .................... ok

===(      53;1  0/6  0/2  1/3    0/120  0/4  0/9  0/2   0/18   0... )===
===(      54;1  0/6  0/2  1/3    0/120  1/4  0/9  0/2   0/18   0... )===
                                                                        

t/basic_obj_api.t ................. ok

===(      57;1  0/6  0/2  1/3    0/120  0/9  0/2   0/18   0/33  ... )===
===(      58;1  0/6  0/2  1/3    0/120  0/9  1/2   0/18   0/33  ... )===
                                                                        

t/html_utf8.t ..................... ok

===(      59;1  0/6  0/2  1/3    0/120  0/9   0/18   0/33  0/?  ... )===
===(      60;1  0/6  0/2  1/3    1/120  0/9   0/18   0/33    0/1... )===
===(      74;1  1/6  0/2  1/3   14/120  0/9   0/18   0/33    0/1... )===
                                                                        

t/all_modules.t ................... ok

===(      79;1  0/2  1/3   14/120  0/9   0/18   0/33    0/111  0... )===
===(      80;1  0/2  1/3   14/120  0/9   0/18   1/33    0/111  0... )===
===(      95;1  0/2  1/3   14/120  1/9   0/18  15/33    0/111  0... )===
                                                                        

t/html_obfu.t ..................... ok

===(     106;1  0/2  1/3   14/120   0/18  18/33    0/111  0/2  0... )===
                                                                        

t/mimeparse.t ..................... ok

===(     121;1  0/2  1/3   14/120   0/18    0/111  0/2  0/?  0/?... )===
                                                                        

t/uribl.t ......................... skipped: Net tests disabled

===(     121;1  0/2  1/3   14/120   0/18    0/111  0/2   0/12  0... )===
===(     122;1  0/2  1/3   14/120   1/18    0/111  0/2   0/12  0... )===
                                                                        

t/mimeheader.t .................... ok

===(     139;1  0/2  1/3   14/120    0/111  0/2   0/12  0/2    0... )===
                                                                        

t/uribl_all_types.t ............... skipped: Net tests disabled

===(     139;1  0/2  1/3   14/120    0/111  0/2   0/12  0/2    0... )===
                                                                        

t/uribl_domains_only.t ............ skipped: Net tests disabled

===(     139;1  0/2  1/3   14/120    0/111  0/2   0/12  0/2    0... )===
===(     140;1  0/2  1/3   14/120    0/111  1/2   0/12  0/2    0... )===
                                                                        

t/uri_html.t ...................... ok

===(     141;1  0/2  1/3   14/120    0/111   0/12  0/2    0/168 ... )===
===(     142;1  0/2  1/3   14/120    1/111   0/12  0/2    0/168 ... )===
                                                                        

t/basic_lint_without_sandbox.t .... ok

===(     222;1  0/2   14/120   79/111   0/12  0/2    0/168  0/? ... )===
                                                                        

t/uri.t ........................... ok

===(     254;1  0/2   14/120   0/12  0/2    0/168  0/?  0/?  0/?... )===
                                                                        

t/uribl_ips_only.t ................ skipped: Net tests disabled

===(     254;2  0/2   14/120   0/12  0/2    0/168  0/?  0/?  0/?... )===
===(     255;2  0/2   14/120   0/12  1/2    0/168  0/2  0/?   0/... )===
                                                                        

t/uri_saferedirect.t .............. ok

===(     256;2  0/2   14/120   0/12    0/168  0/2  0/?   0/38  0... )===
                                                                        

t/urilocalbl.t .................... skipped: Net tests disabled

===(     256;2  0/2   14/120   0/12    0/168  0/2   0/38  0/?   ... )===
===(     257;2  0/2   14/120   1/12    0/168  0/2   0/38  0/?   ... )===
===(     268;2  0/2   24/120   1/12    1/168  0/2   0/38  0/?   ... )===
                                                                        

t/uri_text.t ...................... ok

===(     435;2  0/2   24/120   1/12  0/2   0/38  0/?   0/26    0... )===
===(     436;2  0/2   24/120   1/12  0/2   0/38    0/104   0/26 ... )===
                                                                        

t/regexp_valid.t .................. ok

===(     474;2  0/2   24/120   1/12  0/2   0/38    0/104   0/26 ... )===
                                                                        

t/askdns.t ........................ skipped: Net tests disabled

===(     474;2  0/2   24/120   1/12  0/2   0/38    0/104   0/26 ... )===
                                                                        

t/dnsbl.t ......................... skipped: Net tests disabled

===(     474;2  0/2   24/120   1/12  0/2   0/38    0/104   0/26 ... )===
                                                                        

t/dnsbl_sc_meta.t ................. skipped: Net tests disabled

===(     474;2  0/2   24/120   1/12  0/2   0/38    0/104   0/26 ... )===
===(     475;2  0/2   24/120   1/12  0/2   1/38    0/104   0/26 ... )===
===(     494;2  0/2   24/120   1/12  1/2  19/38    0/104   0/26 ... )===
===(     495;2  0/2   24/120   1/12  1/2  19/38    1/104   0/26 ... )===
===(     555;2  0/2   24/120   1/12  1/2  19/38   60/104   0/26 ... )===
===(     585;3  0/2   24/120   1/12  1/2  19/38   83/104   0/26 ... )===
                                                                        

t/get_headers.t ................... ok

===(     606;3  0/2   24/120   1/12  1/2  19/38   0/26    8/305 ... )===
                                                                        

t/dnsplatform.t ................... skipped: Net tests disabled

===(     606;3  0/2   24/120   1/12  1/2  19/38   0/26    8/305 ... )===
===(     607;3  0/2   24/120   1/12  1/2  19/38   1/26    8/305 ... )===
===(     608;3  0/2   24/120   1/12  1/2  19/38   1/26    8/305 ... )===
                                                                        

t/regexp_named_capture.t .......... ok

===(     621;3  0/2   24/120   1/12  1/2  19/38   1/26    8/305 ... )===
                                                                        

t/dnsbl_subtests.t ................ skipped: Net tests disabled

===(     621;3  0/2   24/120   1/12  1/2  19/38   1/26    8/305 ... )===
                                                                        

t/shortcircuit_before_dns.t ....... skipped: Net tests disabled

===(     621;3  0/2   24/120   1/12  1/2  19/38   1/26    8/305 ... )===
===(     646;3  1/2   48/120   1/12  1/2  19/38   1/26    8/305 ... )===
                                                                        

t/basic_lint.t .................... ok

===(     647;3   48/120   1/12  1/2  19/38   1/26    8/305   0/4... )===
                                                                        

t/rule_names.t .................... skipped: This test requires 'run_rule_name_tests' set to 'y'.

===(     647;3   48/120   1/12  1/2  19/38   1/26    8/305   0/4... )===
                                                                        

t/uridetail.t ..................... ok

===(     649;3   48/120   2/12  19/38   1/26    8/305   0/42  0/9 )=====
                                                                        

t/get_all_headers.t ............... ok

===(     669;3   48/120   3/12   1/26    8/305   0/42  0/9 )============
                                                                        

t/header.t ........................ ok

===(     711;3   51/120   3/12   22/305   0/42  0/9 )===================
===(     733;4   72/120   3/12   22/305   1/42  0/9 )===================
===(     751;4   72/120   3/12   22/305  18/42  1/9 )===================
                                                                        

t/rule_types.t .................... ok

===(     759;4   72/120   3/12   22/305  18/42 )========================
                                                                        

t/basic_meta2.t ................... ok

===(     853;4   5/12   66/305  18/42 )=================================
                                                                        

t/rule_multiple.t ................. ok

===(     877;4   5/12   66/305 )========================================
===(     891;5   7/12   78/305 )========================================
===(     926;6   9/12  111/305 )========================================
                                                                        

t/uri_list.t ...................... ok
t/header_utf8.t ................... 
t/header_utf8.t ................... 155/305 
t/header_utf8.t ................... 220/305 
t/header_utf8.t ................... 270/305 
                                             
t/header_utf8.t ................... ok

t/extracttext.t ................... 1/4 
t/extracttext.t ................... 3/4 
                                         
t/extracttext.t ................... ok

                                      
t/spamd_prefork_stress.t .......... skipped: Spamd prefork stress tests disabled

                                      
t/spamd_prefork_stress_2.t ........ skipped: Spamd prefork stress tests disabled

                                                                        

t/arc.t ........................... skipped: Net tests disabled

===(       0;12   0/44  0/?  0/2  0/?  0/?  0/?  0/?  0/?  0/?  ... )===
                                                                        

t/bayesbdb.t ...................... skipped: BerkeleyDB is unavailable

===(       0;13   0/44  0/2  0/2  0/3  0/?   0/48  0/?   0/54  0... )===
===(       1;13   0/44  0/2  0/2  0/3   0/54   0/48   0/52   1/5... )===
===(      11;13   0/44  0/2  0/2  0/3   0/54   1/48   0/52  10/5... )===
===(      18;13   0/44  0/2  0/2  0/3   1/54   5/48   0/52  12/5... )===
===(      49;13   0/44  0/2  0/2  0/3  10/54  13/48   0/52  25/5... )===
===(      61;13   0/44  0/2  0/2  0/3  12/54  19/48   1/52  25/5... )===
===(      81;13   0/44  0/2  0/2  1/3  19/54  23/48   6/52  28/5... )===
                                                                        

t/autolearn_force_fail.t .......... ok

===(      90;13   0/44  0/2  0/2  19/54  24/48  11/52  29/54   4... )===
===(     114;13   1/44  0/2  0/2  25/54  25/48  18/52  35/54   7... )===
===(     154;13  11/44  1/2  0/2  29/54  29/48  27/52  35/54  19... )===
                                                                        

t/autolearn.t ..................... ok

===(     157;13  11/44  0/2  31/54  29/48  27/52  35/54  19/59  ... )===
===(     161;13  11/44  0/2  32/54  30/48  27/52  35/54  20/59  ... )===
                                                                        

t/blacklist_autolearn.t ........... ok

===(     168;13  11/44  0/2  33/54  31/48  28/52  35/54  22/59  ... )===
===(     169;13  11/44  1/2  33/54  31/48  28/52  35/54  22/59  ... )===
                                                                        

t/autolearn_force.t ............... ok

===(     175;13  11/44  33/54  33/48  29/52  35/54  24/59  0/3  ... )===
===(     193;13  11/44  33/54  33/48  31/52  35/54  39/59  1/3  ... )===
                                                                        

t/blocklist_autolearn.t ........... ok

===(     195;13  11/44  33/54  33/48  31/52  35/54  39/59  0/3  ... )===
===(     196;14  11/44  33/54  33/48  31/52  35/54  39/59  1/3  ... )===
                                                                        

t/body_mod.t ...................... ok

===(     198;14  11/44  33/54  33/48  31/52  35/54  39/59   0/12... )===
===(     199;14  11/44  33/54  33/48  31/52  35/54  39/59   0/12... )===
                                                                        

t/cidrs.t ......................... ok

===(     274;14  11/44  33/54  33/48  31/52  35/54  39/59   0/12... )===
===(     275;14  11/44  33/54  33/48  31/52  35/54  39/59   0/12... )===
                                                                        

t/check_implemented.t ............. ok

===(     276;14  11/44  33/54  33/48  31/52  35/54  39/59   0/12... )===
===(     277;14  11/44  33/54  33/48  31/52  35/54  39/59   1/12... )===
                                                                        

t/body_str.t ...................... ok

===(     288;14  11/44  33/54  33/48  31/52  35/54  39/59  0/?  ... )===
                                                                        

t/config_errs.t ................... skipped: This script does not work yet. There are (a) lots of failures and (b) the 'plan' line means all tests are effectively ignored from 'make test'.

===(     288;14  11/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     289;14  11/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===# Note: This test when successful displays lockfile warning messages
# Jul  8 19:44:57.523 [3151] warn: auto-welcomelist: open of auto-welcomelist file failed: locker: safe_lock: cannot create tmp lockfile ./log/db_awl_path.BzSIni/awl/this_lock_warning_is_ok.lock.localhost.3151 for ./log/db_awl_path.BzSIni/awl/this_lock_warning_is_ok.lock: Not a directory

===(     290;15  11/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     292;15  12/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     293;15  12/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     294;15  12/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     295;15  12/44  33/54  33/48  31/52  35/54  39/59  0/2  ... )===
===(     298;15  12/44  34/54  33/48  31/52  35/54  39/59  1/2  ... )===
                                                                        

t/cpp_comments_in_spamc.t ......... ok

===(     298;15  12/44  34/54  33/48  31/52  35/54  39/59  1/2  ... )===
                                                                        

t/config_text.t ................... ok

===(     304;15  12/44  34/54  33/48  31/52  35/54  39/59  4/4  ... )===
                                                                        

t/config_tree_recurse.t ........... ok

===(     305;15  13/44  34/54  33/48  31/52  35/54  39/59  2/6  ... )===
                                                                        

t/cross_user_config_leak.t ........ ok

===(     318;15  15/44  34/54  33/48  31/52  35/54  39/59  10/14... )===
                                                                        

t/date.t .......................... ok

===(     323;15  16/44  34/54  33/48  31/52  35/54  39/59  2/4  ... )===
===(     337;15  22/44  34/54  34/48  36/52  36/54  39/59  2/4  ... )===
===(     338;16  23/44  34/54  34/48  36/52  36/54  39/59  2/4  ... )===
                                                                        

t/authres.t ....................... ok

===(     359;16  34/54  34/48  36/52  36/54  39/59  2/4  1/4  0/... )===
                                                                        

t/db_awl_path.t ................... ok

===(     361;16  34/54  34/48  36/52  36/54  39/59  1/4  0/5  0/... )===# Jul  8 19:44:58.609 [3170] warn: auto-welcomelist: open of auto-welcomelist file failed: locker: safe_lock: cannot create tmp lockfile ./log/db_awl_path_welcome_block.ME6JsW/awl/this_lock_warning_is_ok.lock.localhost.3170 for ./log/db_awl_path_welcome_block.ME6JsW/awl/this_lock_warning_is_ok.lock: Not a directory

===(     364;17  34/54  34/48  36/52  36/54  40/59  3/4  0/5  0/... )===
===(     366;17  34/54  34/48  36/52  36/54  40/59  4/4  0/5  0/... )===
===(     367;17  34/54  34/48  36/52  36/54  40/59  4/4  0/5  0/... )===
                                                                        

t/db_awl_path_welcome_block.t ..... ok

===(     367;17  34/54  34/48  36/52  36/54  40/59  0/5  0/5  1/... )===
===(     368;17  34/54  34/48  36/52  36/54  40/59  0/5  1/5  1/... )===
===(     369;17  34/54  34/48  36/52  36/54  40/59  0/5  1/5  1/... )===
===(     375;17  35/54  35/48  37/52  37/54  40/59  1/5  2/5  1/... )===
                                                                        

t/db_awl_perms_welcome_block.t .... ok

===(     382;17  36/54  35/48  37/52  37/54  40/59  4/5  1/8  1/... )===
                                                                        

t/db_awl_perms.t .................. ok

===(     386;17  36/54  36/48  38/52  38/54  40/59  1/8  1/8  1/... )===
===(     387;17  36/54  36/48  38/52  38/54  40/59  1/8  1/8  1/... )===
                                                                        

t/dcc.t ........................... skipped: Net tests disabled

===(     389;17  36/54  36/48  38/52  38/54  40/59  2/8  2/8  1/... )===
                                                                        

t/decodeshorturl.t ................ skipped: Net tests disabled

===(     389;17  36/54  36/48  38/52  38/54  40/59  2/8  2/8  1/... )===
===(     390;18  36/54  36/48  38/52  38/54  40/59  2/8  2/8  2/... )===
                                                                        

t/dkim.t .......................... skipped: Net tests disabled

===(     392;18  36/54  36/48  38/52  38/54  40/59  3/8  3/8  2/... )===
===(     397;19  36/54  36/48  38/52  38/54  43/59  3/8  3/8  2/... )===
                                                                        

t/dmarc.t ......................... skipped: Net tests disabled

===(     404;19  38/54  36/48  38/52  40/54  43/59  4/8  4/8  3/... )===
                                                                        

t/desc_wrap.t ..................... ok

===(     414;19  38/54  36/48  38/52  40/54  43/59  4/8  4/8  3/... )===
===(     422;20  38/54  38/48  40/52  41/54  43/59  5/8  5/8  4/... )===
                                                                        

t/bayessdbm_seen_delete.t ......... ok

===(     437;20  40/54  38/48  40/52  43/59  5/8  5/8  4/8  3/8 ... )===
===(     439;20  40/54  38/48  40/52  43/59  5/8  5/8  4/8  4/8 ... )===
                                                                        

t/db_based_welcomelist_ips.t ...... ok

===(     446;20  40/54  38/48  40/52  43/59  7/8  4/8  4/8  0/3 ... )===
                                                                        

t/db_based_welcomelist.t .......... ok

===(     447;20  40/54  38/48  40/52  43/59  4/8  4/8  0/3  3/6 ... )===
                                                                        

t/bayesdbm_flock.t ................ ok

===(     460;20  40/54  42/52  43/59  5/8  4/8  0/3  3/6   0/23 ... )===
===(     463;20  40/54  44/52  43/59  5/8  4/8  0/3  3/6   1/23 ... )===
===(     465;21  40/54  46/52  43/59  5/8  4/8  0/3  3/6   1/23 ... )===
                                                                        

t/bayessdbm.t ..................... ok

===(     471;21  40/54  43/59  5/8  4/8  0/3  3/6   1/23   0/23 ... )===
                                                                        

t/hashbl.t ........................ skipped: Net tests disabled

===(     472;21  40/54  43/59  5/8  5/8  0/3  3/6   1/23   0/23 ... )===
                                                                        

t/enable_compat.t ................. ok

===(     478;21  43/54  43/59  5/8  5/8  0/3   1/23   0/23  0/3 ... )===
===(     479;21  43/54  43/59  5/8  5/8  0/3   1/23   1/23  0/3 ... )===
===(     487;22  43/54  43/59  5/8  5/8  0/3   8/23   1/23  1/3 ... )===
                                                                        

t/fromnamespoof.t ................. ok

===(     489;22  43/54  43/59  5/8  5/8  0/3   8/23   1/23  0/4 ... )===
===(     492;22  43/54  43/59  7/8  5/8  0/3   8/23   1/23  0/4 ... )===
                                                                        

t/db_based_whitelist.t ............ ok

===(     493;22  43/54  43/59  5/8  0/3   8/23   1/23  0/4  1/6 ... )===
                                                                        

t/idn_dots.t ...................... ok

===(     499;22  43/54  43/59  6/8  0/3   8/23   1/23  0/4   0/1... )===
                                                                        

t/db_based_whitelist_ips.t ........ ok

===(     501;22  43/54  43/59  0/3   8/23   1/23  0/4   0/19   0... )===
===(     502;22  43/54  43/59  0/3   8/23   1/23  1/4   0/19   0... )===
                                                                        

t/lang_pl_tests.t ................. skipped: pl tests disabled

===(     511;22  43/54  44/59  0/3   8/23   8/23  2/4   0/19   0... )===
===(     512;22  43/54  44/59  0/3   8/23   8/23  2/4   1/19   0... )===
                                                                        

t/if_can.t ........................ ok

===(     530;22  43/54  44/59  0/3   8/23   8/23  2/4   0/21  0/... )===
===(     534;22  44/54  44/59  0/3  10/23   8/23  2/4   1/21  0/... )===
                                                                        

t/if_else.t ....................... ok

===(     554;22  44/54  44/59  0/3  10/23   8/23  2/4  0/4    0/... )===
===(     555;23  44/54  44/59  0/3  10/23   8/23  2/4  0/4    1/... )===
                                                                        

t/ip_addrs.t ...................... ok

===(     659;23  44/54  44/59  0/3  10/23   8/23  2/4  0/4  0/8 ... )===
                                                                        

t/gtube.t ......................... ok

===(     661;23  44/54  44/59  0/3  10/23   8/23  0/4  0/8   0/2... )===
===(     662;23  44/54  44/59  0/3  10/23   8/23  1/4  0/8   0/2... )===
                                                                        

t/ifversion.t ..................... ok

===(     665;23  44/54  44/59  0/3  10/23   8/23  0/8   0/26  0/... )===
===(     670;23  44/54  46/59  0/3  10/23  10/23  0/8   1/26  0/... )===
                                                                        

t/memory_cycles.t ................. skipped: Devel::Cycle module required for this test

===(     674;23  44/54  46/59  0/3  10/23  10/23  0/8   5/26  0/... )===
===(     677;23  46/54  46/59  0/3  10/23  10/23  1/8   5/26  0/... )===
                                                                        

t/bayesdbm.t ...................... ok

===(     692;23  46/59  0/3  17/23  10/23  1/8   5/26  0/2  0/1 ... )===
===(     700;23  46/59  0/3  17/23  17/23  1/8   5/26  0/2  1/1 ... )===
                                                                        

t/local_tests_only.t .............. ok

===(     700;23  46/59  0/3  17/23  17/23  1/8   5/26  0/2  0/3 ... )===
===(     701;24  46/59  0/3  17/23  17/23  1/8   5/26  0/2  0/3 ... )===
                                                                        

t/missing_hb_separator.t .......... ok

===(     713;24  46/59  0/3  17/23  17/23  1/8   5/26  0/2  0/3 ... )===
===(     714;24  46/59  0/3  17/23  17/23  1/8   5/26  0/2  0/3 ... )===
===(     718;24  48/59  0/3  17/23  17/23  1/8   5/26  1/2  0/3 ... )===
                                                                        

t/lint_nocreate_prefs.t ........... ok

===(     719;24  48/59  0/3  17/23  17/23  1/8   5/26  0/3   2/9... )===
===(     720;24  48/59  0/3  17/23  17/23  1/8   5/26  1/3   2/9... )===
                                                                        

t/metadata.t ...................... ok

===(     722;24  48/59  0/3  17/23  17/23  1/8   5/26   2/97   0... )===
===(     723;24  48/59  0/3  17/23  17/23  1/8   5/26   2/97   1... )===
                                                                        

t/olevbmacro.t .................... skipped: Need IO::String for this test

===(     728;24  48/59  0/3  17/23  17/23  1/8   5/26   2/97   6... )===
                                                                        

t/freemail.t ...................... ok

===(     734;24  48/59  0/3  17/23  1/8   5/26   2/97   6/18  0/... )===
                                                                        

t/freemail_welcome_block.t ........ ok

===(     746;24  48/59  0/3  1/8   5/26   8/97   6/18  0/1  0/9 ... )===
===(     748;25  48/59  0/3  1/8   5/26   9/97   7/18  0/1  0/9 ... )===
                                                                        

t/perlcritic.t .................... skipped: This test requires Test::Perl::Critic

===(     748;25  48/59  0/3  1/8   5/26   9/97   7/18  0/1  0/9 ... )===
===(     749;25  48/59  0/3  1/8   5/26   9/97   7/18  1/1  0/9 ... )===
                                                                        

t/nonspam.t ....................... ok

===(     749;25  48/59  0/3  1/8   5/26   9/97   7/18  0/9   0/1... )===
===(     758;25  50/59  0/3  1/8  11/26   9/97   7/18  1/9   0/1... )===
                                                                        

t/mkrules_else.t .................. ok

===(     769;25  50/59  0/3  1/8  11/26   9/97  1/9   0/17  0/2 ... )===
===(     770;25  50/59  0/3  1/8  11/26   9/97  1/9   1/17  0/2 ... )===
                                                                        

t/pdfinfo.t ....................... ok

===(     786;25  50/59  0/3  1/8  11/26   9/97  1/9  0/2  0/6  0... )===
                                                                        

t/podchecker.t .................... skipped: This test requires Test::Pod

===(     792;25  50/59  0/3  1/8  11/26  15/97  1/9  0/2  0/6  0... )===
===(     793;26  50/59  0/3  1/8  11/26  15/97  1/9  0/2  1/6  0... )===
                                                                        

t/plugin.t ........................ ok

===(     798;26  50/59  0/3  1/8  11/26  15/97  1/9  0/2  0/9  0... )===
===(     811;26  50/59  0/3  2/8  11/26  23/97  4/9  0/2  1/9  0... )===
                                                                        

t/plugin_file.t ................... ok

===(     819;26  50/59  0/3  2/8  11/26  23/97  4/9  0/2  0/2  0... )===
===(     824;26  52/59  0/3  2/8  13/26  23/97  4/9  0/2  1/2  0... )===
                                                                        

t/plugin_priorities.t ............. ok

===(     825;26  52/59  0/3  2/8  13/26  23/97  4/9  0/2  0/3   ... )===
                                                                        

t/bayessql.t ...................... ok

===(     832;26  0/3  2/8  13/26  23/97  4/9  0/2  0/3   0/10   ... )===
===(     841;26  0/3  2/8  13/26  31/97  4/9  0/2  0/3   1/10   ... )===
                                                                        

t/priorities.t .................... ok

===(     850;26  0/3  2/8  13/26  31/97  4/9  0/2  0/3   0/10  0... )===
                                                                        

t/razor2.t ........................ skipped: Net tests disabled

===(     850;26  0/3  2/8  13/26  31/97  4/9  0/2  0/3   0/10  0... )===
===(     851;26  0/3  2/8  13/26  31/97  4/9  1/2  0/3   0/10  0... )===
                                                                        

t/phishing.t ...................... ok

===(     852;26  0/3  2/8  13/26  31/97  4/9  0/3   0/10  0/?  0... )===
===(     853;26  0/3  2/8  13/26  31/97  4/9  1/3   0/10  0/?  0... )===
                                                                        

t/prefs_include.t ................. ok

===(     855;26  0/3  2/8  13/26  31/97  4/9   0/10  0/?  0/?  0... )===
                                                                        

t/pyzor.t ......................... skipped: Net tests disabled

===(     855;26  0/3  2/8  13/26  31/97  4/9   0/10  0/?  0/?  0... )===
===(     856;26  0/3  2/8  13/26  31/97  4/9   1/10    0/147  0/... )===
                                                                        

t/priorities_welcome_block.t ...... ok

===(     865;26  0/3  2/8  13/26  31/97  4/9    0/147  0/?  0/6 ... )===
===(     866;27  0/3  2/8  13/26  32/97  4/9    0/147  0/?  0/6 ... )===
===(     874;27  0/3  2/8  13/26  39/97  4/9    0/147  0/?  0/6 ... )===
===(     875;27  0/3  2/8  13/26  39/97  4/9    1/147  0/?  0/6 ... )===
===(     876;27  0/3  2/8  13/26  39/97  4/9    1/147    1/128  ... )===
                                                                        

t/originating_ip_hdr.t ............ ok

===(     886;27  0/3  2/8  18/26  39/97    1/147    1/128  0/6  ... )===
                                                                        

t/rcvd_parser.t ................... ok

===(    1059;27  0/3  2/8  18/26  56/97   11/128  0/6  0/9   1/1... )===
===(    1067;27  0/3  3/8  18/26  56/97   17/128  0/6  1/9   1/1... )===
===(    1068;27  0/3  3/8  18/26  56/97   17/128  0/6  1/9   1/1... )===
                                                                        

t/relative_scores.t ............... ok

===(    1072;27  0/3  3/8  18/26  56/97   17/128  0/6  2/9   1/1... )===
                                                                        

t/recreate.t ...................... ok

===(    1081;27  0/3  3/8  18/26  57/97   18/128  0/6   1/10  0/... )===
===(    1132;28  0/3  3/8  18/26  57/97   69/128  0/6   1/10  0/... )===
                                                                        

t/line_endings.t .................. ok

===(    1154;28  0/3  3/8  67/97   73/128  0/6   1/10  0/6  0/8 ... )===
===(    1167;28  0/3  3/8  67/97   85/128  0/6   1/10  1/6  0/8 ... )===
                                                                        

t/reuse.t ......................... skipped: no mass check

===(    1167;28  0/3  3/8  67/97   85/128  0/6   1/10  1/6  0/8 ... )===
===(    1202;28  0/3  3/8  84/97   99/128  1/6   4/10  1/6  0/8 ... )===
===(    1206;28  0/3  3/8  84/97   99/128  4/6   4/10  1/6  0/8 ... )===
                                                                        

t/reportheader_8bit.t ............. ok

===(    1208;28  0/3  3/8  84/97   99/128  4/6   4/10  1/6  0/8 ... )===
===(    1209;28  0/3  3/8  84/97   99/128  4/6   4/10  1/6  0/8 ... )===
                                                                        

t/reportheader.t .................. ok

===(    1219;28  0/3  3/8  84/97   99/128  4/6   4/10  1/6  0/8 ... )===
                                                                        

t/root_spamd.t .................... skipped: root tests disabled

===(    1237;28  0/3  3/8  84/97  117/128  4/6   4/10  1/6  0/8 ... )===# skipping IP::Country::DB_File tests (not installed or DB_File bdb version too old)

===(    1252;29  0/3  4/8  85/97  126/128  4/6   4/10  5/6  0/8 ... )===
===(    1253;29  0/3  4/8  85/97  126/128  4/6   4/10  5/6  1/8 ... )===
                                                                        

t/root_spamd_tell_paranoid.t ...... skipped: root tests disabled

===(    1255;29  0/3  4/8  86/97  127/128  4/6   4/10  5/6  1/8 ... )===
                                                                        

t/root_spamd_tell.t ............... skipped: root tests disabled

===(    1256;29  0/3  4/8  86/97  127/128  5/6   4/10  5/6  1/8 ... )===
                                                                        

t/root_spamd_tell_x.t ............. skipped: root tests disabled

===(    1258;29  0/3  4/8  87/97  127/128  5/6   4/10  6/6  1/8 ... )===
                                                                        

t/relaycountry.t .................. ok

===(    1259;29  0/3  4/8  87/97  127/128  6/6   4/10  1/8  0/? ... )===
                                                                        

t/recips.t ........................ ok

===(    1259;29  0/3  4/8  87/97  127/128   4/10  1/8  0/?  0/? ... )===
                                                                        

t/root_spamd_tell_x_paranoid.t .... skipped: root tests disabled

===(    1263;29  0/3  4/8  89/97  128/128   4/10  2/8  0/?  0/? ... )===
                                                                        

t/re_base_extraction.t ............ ok

===(    1263;29  0/3  4/8  89/97   4/10  2/8  0/?  0/?  0/?  0/?... )===
                                                                        

t/mkrules.t ....................... ok

===(    1273;29  0/3  4/8   4/10  4/8  0/?  0/?  0/?  0/?  0/?  ... )===
                                                                        

t/report_safe.t ................... ok

===(    1278;29  0/3  4/8   5/10  0/?  0/?  0/?  0/?  0/?  0/?  ... )===
                                                                        

t/root_spamd_x_u.t ................ skipped: root tests disabled

===(    1278;29  0/3  4/8   5/10  0/?  0/?  0/?  0/?  0/?  0/1  ... )===
                                                                        

t/root_spamd_u.t .................. skipped: root tests disabled

===(    1278;30  0/3  4/8   5/10  0/?  0/?  0/?  0/?  0/1  0/1  ... )===
                                                                        

t/root_spamd_u_dcc.t .............. skipped: root tests disabled

===(    1278;30  0/3  4/8   5/10  0/?  0/?  0/?  0/1  0/1  0/?  ... )===
                                                                        

t/root_spamd_x_paranoid.t ......... skipped: root tests disabled

===(    1278;30  0/3  4/8   5/10  0/?  0/?  0/1  0/1  0/?  0/?  ... )===
                                                                        

t/root_spamd_x.t .................. skipped: root tests disabled

===(    1278;30  0/3  4/8   5/10  0/?  0/1  0/1  0/?  0/?  0/?  ... )===
                                                                        

t/root_spamd_virtual.t ............ skipped: root tests disabled

===(    1278;30  0/3  4/8   5/10  0/1  0/1  0/?  0/?  0/?  0/?  ... )===
                                                                        

t/sa_txrep_sql.t .................. skipped: Net tests disabled

===(    1279;30  0/3  5/8   5/10  0/1  0/1  0/?  0/?  0/8  0/?  ... )===
                                                                        

t/sa_txrep_welcomelist_out.t ...... skipped: Net tests disabled

===(    1279;30  0/3  5/8   5/10  0/1  0/1  0/?  0/?  0/8  0/?  ... )===
                                                                        

t/recursion.t ..................... ok

===(    1284;30  0/3  5/8  0/1  0/1  0/?   0/24  0/8  0/?  0/?  ... )===
===(    1285;30  0/3  5/8  0/1  0/1  0/?   0/24  0/8   1/15   0/... )===
                                                                        

t/sha1.t .......................... ok

===(    1299;30  0/3  5/8  0/1  0/1  0/?   0/24  0/8   0/21  0/7... )===
===(    1300;31  0/3  5/8  1/1  0/1  0/7   0/24  0/8   0/21  0/7... )===
                                                                        

t/sa_awl.t ........................ ok

===(    1300;31  0/3  5/8  0/1  0/7   0/24  0/8   0/21  0/7  0/2... )===
===(    1301;31  0/3  5/8  0/1  0/7   0/24  0/8   1/21  0/7  0/2... )===
===(    1302;31  0/3  5/8  1/1  0/7   0/24  0/8   1/21  0/7  0/2... )===
                                                                        

t/sa_awl_welcome_block.t .......... ok

===(    1302;31  0/3  5/8  0/7   0/24  0/8   1/21  0/7  0/2  0/9... )===
===(    1308;31  0/3  5/8  0/7   0/24  0/8   6/21  1/7  0/2  0/9... )===
                                                                        

t/spam.t .......................... ok

===(    1314;31  0/3  5/8  0/7   0/24  0/8   6/21  0/2  0/9  0/2... )===
===(    1317;32  0/3  7/8  0/7   0/24  1/8   6/21  0/2  0/9  0/2... )===
                                                                        

t/lang_lint.t ..................... ok

===(    1324;32  0/3  0/7   0/24  1/8  12/21  0/2  0/9  0/2  0/2... )===
===(    1325;33  0/3  0/7   0/24  2/8  12/21  0/2  0/9  0/2  0/2... )===
===(    1332;33  0/3  0/7   0/24  2/8  18/21  1/2  0/9  0/2  0/2... )===
                                                                        

t/spamc.t ......................... ok

===(    1333;33  0/3  0/7   0/24  2/8  18/21  0/9  0/2  0/2  0/2... )===
===(    1334;33  0/3  0/7   0/24  2/8  18/21  0/9  1/2  0/2  0/2... )===
                                                                        

t/spamc_bug6176.t ................. ok

===(    1335;33  0/3  0/7   0/24  2/8  18/21  0/9  0/2  0/2  0/4... )===
                                                                        

t/spamc_H.t ....................... skipped: Net tests disabled

===(    1335;33  0/3  0/7   0/24  2/8  18/21  0/9  0/2  0/2  0/4... )===
                                                                        

t/shortcircuit.t .................. ok

===(    1338;33  0/3  0/7   0/24  2/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1339;34  0/3  0/7   0/24  3/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1340;35  0/3  0/7   0/24  4/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1342;36  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===
                                                                        

t/spamc_l.t ....................... ok

===(    1345;36  0/3  0/7   0/24  5/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1346;37  0/3  0/7   0/24  6/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1347;38  0/3  0/7   0/24  7/8  0/9  0/2  0/2  0/4  0/2  ... )===
===(    1348;38  0/3  1/7   0/24  7/8  0/9  0/2  0/2  0/4  0/2  ... )===
                                                                        

t/sa_txrep.t ...................... ok

===(    1349;38  0/3  1/7   0/24  0/9  0/2  0/2  0/4  0/2  0/5  ... )===
===(    1354;38  0/3  5/7   0/24  1/9  0/2  0/2  0/4  0/2  0/5  ... )===
===(    1356;39  0/3  6/7   0/24  2/9  0/2  0/2  0/4  0/2  0/5  ... )===Failed to create connection to spamd daemon: Connection refused

                                                                        

t/sa_check_spamd.t ................ ok

===(    1360;39  0/3   0/24  5/9  0/2  0/2  0/4  0/2  0/5  0/9  ... )===
                                                                        

t/spamc_B.t ....................... ok

===(    1364;39  0/3   0/24  0/2  0/2  0/4  0/2  0/5  0/9   0/18... )===
===(    1365;40  0/3   0/24  1/2  0/2  0/4  0/2  0/5  0/9   0/18... )===
===(    1366;40  0/3   0/24  1/2  1/2  0/4  0/2  0/5  0/9   0/18... )===
===(    1367;40  0/3   0/24  1/2  1/2  1/4  0/2  0/5  0/9   0/18... )===
                                                                        

t/spamc_cf.t ...................... ok

===(    1370;40  0/3   0/24  1/2  1/2  0/2  0/5  0/9   0/18  0/7... )===
===(    1371;40  0/3   0/24  1/2  1/2  1/2  0/5  0/9   0/18  0/7... )===
===(    1372;41  0/3   0/24  1/2  1/2  1/2  1/5  0/9   0/18  0/7... )===
===(    1376;41  0/3   0/24  1/2  1/2  1/2  4/5  1/9   0/18  0/7... )===
                                                                        

t/spamc_E.t ....................... ok

===(    1379;41  0/3   0/24  1/2  1/2  4/5  3/9   0/18  0/7   0/... )===
===(    1384;41  0/3   0/24  1/2  1/2  4/5  7/9   0/18  0/7   0/... )===
                                                                        

t/spamc_y.t ....................... ok

===(    1385;41  0/3   0/24  1/2  1/2  4/5  7/9   0/18  0/7   0/... )===
===(    1386;42  0/3   0/24  1/2  1/2  5/5  7/9   0/18  0/7   0/... )===
                                                                        

t/spamc_headers.t ................. ok

===(    1386;42  0/3   0/24  1/2  1/2  7/9   0/18  0/7   0/49  0... )===
                                                                        

t/spamc_c.t ....................... ok

===(    1387;42  0/3   0/24  1/2  7/9   0/18  0/7   0/49  0/9   ... )===
                                                                        

t/spamc_c_stdout_closed.t ......... ok

===(    1388;42  0/3   0/24  7/9   0/18  0/7   0/49  0/9   0/14 ... )===
===(    1389;42  0/3   0/24  7/9   0/18  0/7   0/49  0/9   0/14 ... )===
                                                                        

t/spamc_optC.t .................... ok

===(    1391;42  0/3   0/24   0/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1392;42  0/3   1/24   0/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1395;43  0/3   4/24   0/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1404;43  0/3  12/24   1/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1408;44  0/3  12/24   5/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1415;45  0/3  12/24  12/18  0/7   0/49  0/9   0/14  0/5 ... )===
===(    1421;45  0/3  12/24  17/18  1/7   0/49  0/9   0/14  0/5 ... )===
===(    1426;46  0/3  16/24  17/18  2/7   0/49  0/9   0/14  0/5 ... )===
                                                                        

t/spamc_optL.t .................... ok

===(    1432;46  0/3  21/24  2/7   0/49  0/9   0/14  0/5   1/52 ... )===
                                                                        

t/sa_compile.t .................... ok

===(    1435;46  0/3  2/7   0/49  0/9   0/14  0/5   1/52    0/11... )===
===(    1438;46  0/3  4/7   1/49  0/9   0/14  0/5   1/52    0/11... )===
                                                                        

t/spamd_ldap.t .................... skipped: LDAP tests disabled

===(    1442;46  0/3  4/7   5/49  0/9   0/14  0/5   1/52    0/11... )===
===(    1447;48  0/3  5/7   9/49  0/9   0/14  0/5   1/52    0/11... )===
                                                                        

t/spamc_x_e.t ..................... ok

===(    1449;48  0/3   9/49  0/9   0/14  0/5   1/52    0/110   0... )===
===(    1450;48  0/3   9/49  1/9   0/14  0/5   1/52    0/110   0... )===
                                                                        

t/spamc_z.t ....................... ok

===(    1458;48  0/3   9/49   0/14  0/5   1/52    0/110   0/93  ... )===
===(    1459;48  0/3   9/49   1/14  0/5   1/52    0/110   0/93  ... )===# NOTE: A rare single failure in this test may be a race condition in the test that can be ignored

===(    1470;49  0/3   9/49  11/14  1/5   1/52    0/110   0/93  ... )===
                                                                        

t/spamd.t ......................... ok

===(    1487;49  0/3   9/49  2/5  14/52    0/110   0/93   0/93  ... )===
===(    1488;50  0/3   9/49  3/5  14/52    0/110   0/93   0/93  ... )===
                                                                        

t/spamd_allow_user_rules.t ........ ok

===(    1490;50  0/3   9/49  14/52    0/110   0/93   0/93   0/22... )===
===(    1495;50  0/3   9/49  18/52    1/110   0/93   0/93   0/22... )===
===(    1498;50  0/3   9/49  18/52    3/110   1/93   0/93   0/22... )===
                                                                        

t/spamd_prefork_stress_3.t ........ skipped: Spamd prefork stress tests disabled

===(    1499;50  0/3   9/49  18/52    3/110   2/93   0/93   0/22... )===
===(    1500;50  0/3   9/49  18/52    3/110   2/93   1/93   0/22... )===
                                                                        

t/spamd_prefork_stress_4.t ........ skipped: Spamd prefork stress tests disabled

===(    1502;51  0/3   9/49  18/52    3/110   2/93   3/93   0/22... )===
===(    1509;52  0/3   9/49  18/52    5/110   5/93   5/93   0/22... )===
===(    1512;53  0/3   9/49  18/52    7/110   5/93   5/93   1/22... )===
===(    1527;54  0/3   9/49  18/52    7/110   5/93   5/93  16/22... )===
===(    1538;55  0/3  11/49  18/52   12/110   5/93   5/93  20/22... )===
                                                                        

t/spamd_maxchildren.t ............. ok

===(    1540;55  0/3  11/49  18/52   12/110   5/93   5/93  0/1  ... )===
===(    1541;55  0/3  11/49  18/52   12/110   5/93   5/93  1/1  ... )===
                                                                        

t/spamd_maxsize.t ................. ok

===(    1541;55  0/3  11/49  18/52   12/110   5/93   5/93   0/20... )===
===(    1545;56  0/3  11/49  18/52   15/110   5/93   5/93   1/20... )===
===(    1565;56  0/3  11/49  18/52   15/110   5/93   5/93  20/20... )===
                                                                        

t/spamd_parallel.t ................ ok

===(    1573;57  0/3  11/49  18/52   18/110   5/93   5/93  6/6  ... )===
                                                                        

t/spamd_plugin.t .................. ok

===(    1573;57  0/3  11/49  18/52   18/110   5/93   5/93  0/4  ... )===
===(    1585;57  0/3  11/49  29/52   18/110   5/93   5/93  0/4  ... )===
===(    1592;58  0/3  11/49  29/52   18/110   5/93   5/93  1/4  ... )===
                                                                        

t/spamd_port.t .................... ok

===(    1595;58  0/3  11/49  29/52   18/110   5/93   5/93   0/10... )===
===(    1596;58  0/3  11/49  29/52   18/110   5/93   5/93   1/10... )===
===(    1612;59  0/3  11/49  31/52   23/110   5/93   5/93  10/10... )===
                                                                        

t/spamd_protocol_10.t ............. ok

===(    1612;59  0/3  11/49  31/52   23/110   5/93   5/93  0/6  ... )===
===(    1626;60  0/3  11/49  31/52   26/110  10/93  11/93  0/6  ... )===
===(    1635;61  0/3  11/49  31/52   29/110  14/93  13/93  0/6  ... )===
===(    1637;62  0/3  11/49  31/52   29/110  14/93  14/93  1/6  ... )===
===(    1642;62  0/3  11/49  31/52   29/110  14/93  14/93  5/6  ... )===
===(    1653;63  0/3  12/49  31/52   34/110  14/93  14/93  5/6  ... )===
                                                                        

t/spamd_report.t .................. ok

===(    1655;63  0/3  13/49  31/52   34/110  14/93  14/93   6/10... )===
                                                                        

t/spamd_report_ifspam.t ........... ok

===(    1659;63  0/3  13/49  31/52   34/110  14/93  14/93   7/32... )===
===(    1663;64  0/3  14/49  31/52   37/110  14/93  14/93   7/32... )===
                                                                        

t/spamc_x_E_R.t ................... ok

===(    1698;64  0/3  31/52   37/110  14/93  14/93   7/32  0/9  ... )===
===(    1723;65  0/3  32/52   40/110  14/93  14/93  28/32  0/9  ... )===
===(    1731;65  0/3  36/52   40/110  14/93  14/93  31/32  1/9  ... )===	Not found: firstline =  Return-Path: sb55sb55@yahoo.com at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: endsinnums =  TEST_ENDSNUMS at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: noreal =  TEST_NOREALNAME at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: flag =  X-Spam-Flag: YES at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: stars =  X-Spam-Level: ********** at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
	Not found: status =  X-Spam-Status: Yes, score= at t/spamd_ssl.t line 28.

#   Failed test at t/SATest.pm line 929.
Output can be examined in: log/spamd_ssl.yQJNWx/d.spamd_ssl/out.0
# Looks like you failed 6 tests of 9.

                                                                        

t/spamd_ssl.t ..................... Dubious, test returned 6 (wstat 1536, 0x600)
Failed 6/9 subtests 

===(    1739;65  0/3  36/52   40/110  14/93  14/93  31/32  0/9  ... )===
                                                                        

t/spamd_sql_prefs.t ............... ok

===(    1740;65  0/3  36/52   40/110  14/93  14/93  0/9  0/2  0/... )===
===(    1741;66  0/3  37/52   40/110  14/93  14/93  0/9  0/2  0/... )===
===(    1744;66  0/3  39/52   40/110  14/93  14/93  1/9  0/2  0/... )===
                                                                        

t/spamd_ssl_z.t ................... ok

===(    1752;66  0/3  39/52   40/110  14/93  14/93  0/2  0/3  0/... )===perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_CTYPE = (unset),
	LC_NUMERIC = (unset),
	LC_COLLATE = (unset),
	LC_TIME = (unset),
	LC_MESSAGES = (unset),
	LC_MONETARY = (unset),
	LC_ADDRESS = (unset),
	LC_IDENTIFICATION = (unset),
	LC_MEASUREMENT = (unset),
	LC_PAPER = (unset),
	LC_TELEPHONE = (unset),
	LC_NAME = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").

===(    1766;74  0/3  46/52   47/110  14/93  14/93  0/2  0/3  0/... )===
===(    1768;74  0/3  46/52   48/110  14/93  14/93  1/2  0/3  0/... )===
===(    1770;74  0/3  47/52   48/110  14/93  14/93  1/2  0/3  0/... )===
===(    1773;74  0/3  48/52   48/110  14/93  14/93  2/2  0/3  1/... )===
                                                                        

t/spamd_stop.t .................... ok

===(    1773;74  0/3  48/52   48/110  14/93  14/93  0/3  1/7  1/... )===
===(    1776;74  0/3  49/52   48/110  14/93  14/93  1/3  1/7  2/... )===
                                                                        

t/spamd_symbols.t ................. ok

===(    1785;74  0/3  51/52   48/110  14/93  14/93  4/7  4/4   0... )===
                                                                        

t/spamd_unix.t .................... ok

===(    1786;74  0/3  51/52   48/110  14/93  14/93  5/7   0/10  ... )===
                                                                        

t/spamd_client.t .................. ok

===(    1788;74  0/3   48/110  14/93  14/93  6/7   0/10   0/20  ... )===
                                                                        

t/spamd_syslog.t .................. ok

===(    1789;74  0/3   48/110  14/93  14/93   0/10   0/20  0/3  ... )===
===(    1790;74  0/3   48/110  14/93  14/93   1/10   0/20  0/3  ... )===
                                                                        

t/spamd_unix_and_tcp.t ............ ok

===(    1799;74  0/3   48/110  14/93  14/93   0/20  0/3  0/?  0/... )===
===(    1800;74  0/3   48/110  14/93  14/93   1/20  0/3  0/?  0/... )===
                                                                        

t/spamd_user_rules_leak.t ......... ok

===(    1819;74  0/3   48/110  14/93  14/93  0/3  0/?  0/?  0/? ... )===
                                                                        

t/spf.t ........................... skipped: Net tests disabled

===(    1819;74  0/3   48/110  14/93  14/93  0/3  0/?  0/?  0/? ... )===
                                                                        

t/spf_welcome_block.t ............. skipped: Net tests disabled

===(    1819;74  0/3   48/110  14/93  14/93  0/3  0/?  0/?   0/2... )===
===(    1820;74  0/3   48/110  14/93  14/93  0/3  0/?  0/8   0/2... )===
                                                                        

t/stop_always_matching_regexps.t .. ok

===(    1846;74  0/3   63/110  14/93  14/93  0/3  0/?  0/8   0/2... )===
===(    1851;75  0/3   67/110  14/93  14/93  1/3  0/8  0/8   0/2... )===
                                                                        

t/spamd_utf8.t .................... ok

===(    1853;75  0/3   67/110  14/93  14/93  0/8  0/8   0/23   0... )===
===(    1854;75  0/3   67/110  14/93  14/93  0/8  0/8   1/23   0... )===
===(    1855;75  0/3   67/110  14/93  14/93  0/8  0/8   1/23   0... )===
===(    1857;75  0/3   67/110  14/93  14/93  0/8  0/8   1/23   1... )===
===(    1861;75  0/3   70/110  14/93  14/93  0/8  0/8   1/23   1... )===
                                                                        

t/stripmarkup.t ................... ok

===(    1864;75  0/3   70/110  14/93  14/93  0/8  0/8   1/23   1... )===
===(    1868;75  0/3   70/110  14/93  14/93  0/8  0/8   1/23   1... )===
                                                                        

t/tainted_msg.t ................... ok

===(    1876;75  0/3   70/110  14/93  14/93  0/8  0/8   1/23   1... )===
===(    1877;76  0/3   70/110  14/93  14/93  0/8  0/8   2/23   1... )===
===(    1879;76  0/3   70/110  14/93  14/93  0/8  0/8   3/23   1... )===
===(    1901;76  0/3   73/110  23/93  14/93  0/8  0/8   7/23   4... )===
===(    1902;77  0/3   73/110  23/93  15/93  0/8  0/8   7/23   4... )===
===(    1914;77  0/3   73/110  23/93  23/93  0/8  0/8   7/23   7... )===
                                                                        

t/text_bad_ctype.t ................ ok

===(    1932;77  0/3   73/110  29/93  23/93  0/8  0/8  10/23  10... )===
===(    1935;78  0/3   73/110  29/93  24/93  0/8  0/8  10/23  10... )===
===(    1939;78  0/3   73/110  29/93  27/93  0/8  0/8  10/23  10... )===
===(    2017;79  0/3   78/110  32/93  27/93  0/8  0/8  16/23  16... )===
                                                                        

t/trust_path.t .................... ok

===(    2070;79  0/3   78/110  32/93  32/93  0/8  0/8  19/23  16... )===
                                                                        

t/strip_no_subject.t .............. ok

===(    2074;79  0/3   78/110  32/93  32/93  0/8  0/8  19/23  19... )===
===(    2081;79  0/3   81/110  32/93  32/93  0/8  0/8  22/23  19... )===
                                                                        

t/util_wrap.t ..................... ok

===(    2085;79  0/3   81/110  32/93  32/93  0/8  0/8  22/23  19... )===
===(    2086;80  0/3   81/110  32/93  32/93  0/8  0/8  22/23  19... )===
===(    2089;80  0/3   81/110  32/93  32/93  0/8  0/8  22/23  19... )===
                                                                        

t/sql_based_welcomelist.t ......... ok

===(    2102;80  0/3   81/110  32/93  32/93  0/8  0/8  22/23  20... )===
                                                                        

t/sql_based_whitelist.t ........... ok

===(    2108;80  0/3   84/110  32/93  32/93  0/8  0/8  22/98   5... )===
===(    2109;81  0/3   84/110  32/93  32/93  0/8  0/8  22/98   5... )===
===(    2119;81  0/3   84/110  32/93  32/93  0/8  1/8  25/98   5... )===
===(    2120;81  0/3   84/110  32/93  32/93  0/8  1/8  25/98   5... )===
===(    2135;81  0/3   84/110  32/93  32/93  0/8  7/8  25/98   5... )===
===(    2137;81  0/3   84/110  32/93  32/93  1/8  7/8  25/98   5... )===
===(    2146;82  0/3   84/110  32/93  32/93  7/8  7/8  27/98   5... )===
                                                                        

t/utf8.t .......................... ok

===(    2148;82  0/3   84/110  32/93  32/93  7/8  7/8  27/98   5... )===
                                                                        

t/welcomelist_subject.t ........... ok

===(    2159;82  0/3   84/110  32/93  32/93  7/8  7/8  30/98   6... )===
                                                                        

t/spamd_whitelist_leak.t .......... ok

===(    2160;82  0/3   84/110  32/93  32/93  7/8  30/98   6/33  ... )===
                                                                        

t/spamd_welcomelist_leak.t ........ ok

===(    2163;82  0/3   86/110  32/93  32/93  30/98   6/33   5/35... )===
===(    2166;83  0/3   86/110  32/93  32/93  30/98   6/33   7/35... )===
                                                                        

t/welcomelist_to.t ................ ok

===(    2166;83  0/3   86/110  32/93  32/93  30/98   6/33   7/35... )===
===(    2176;83  0/3   86/110  32/93  32/93  32/98   8/33   8/35... )===
===(    2178;83  0/3   86/110  32/93  32/93  32/98   8/33   8/35... )===
===(    2182;83  0/3   86/110  32/93  32/93  32/98   8/33   8/35... )===
                                                                        

t/whitelist_to.t .................. ok

===(    2182;83  0/3   86/110  32/93  32/93  32/98   8/33   8/35... )===
===(    2189;83  0/3   92/110  32/93  32/93  32/98   8/33   8/35... )===
===(    2198;84  0/3   92/110  32/93  32/93  35/98   8/33   8/35... )===
                                                                        

t/whitelist_subject.t ............. ok

===(    2207;84  0/3   92/110  32/93  32/93  35/98   8/33  10/35... )===
===(    2213;84  0/3   96/110  32/93  32/93  35/98   8/33  10/35... )===
===(    2219;85  0/3   96/110  32/93  32/93  37/98   8/33  11/35... )===
                                                                        

t/wlbl_uri.t ...................... ok

===(    2252;85  0/3   96/110  32/93  32/93  40/98  10/33  13/35... )===
===(    2253;86  0/3   96/110  32/93  32/93  40/98  10/33  13/35... )===
                                                                        

t/welcomelist_from.t .............. ok

===(    2272;86  0/3   96/110  36/93  32/93  42/98  11/33  14/35... )===
===(    2287;87  0/3  101/110  36/93  33/93  42/98  11/33  16/35... )===
===(    2313;88  0/3  103/110  41/93  37/93  47/98  11/33  19/35... )===
                                                                        

t/whitelist_from.t ................ ok

===(    2324;88  0/3  103/110  41/93  41/93  50/98  11/33  19/35... )===
===(    2340;89  0/3  106/110  41/93  41/93  53/98  12/33  26/35... )===
===(    2358;90  0/3  106/110  41/93  41/93  60/98  13/33  29/35... )===
===(    2377;91  0/3  108/110  41/93  41/93  65/98  13/33  35/35... )===
                                                                        

t/welcomelist_addrs.t ............. ok

===(    2377;91  0/3  108/110  41/93  41/93  65/98  13/33  28/35 )======
                                                                        

t/spamd_hup.t ..................... ok

===(    2391;91  0/3  41/93  41/93  70/98  14/33  34/35 )===============
===(    2392;92  0/3  41/93  41/93  70/98  14/33  35/35 )===============
                                                                        

t/whitelist_addrs.t ............... ok

===(    2394;92  0/3  41/93  41/93  72/98  14/33 )======================
===(    2401;93  0/3  41/93  41/93  78/98  15/33 )======================
===(    2409;94  0/3  41/93  41/93  86/98  15/33 )======================
===(    2414;95  0/3  41/93  41/93  91/98  15/33 )======================
                                                                        

t/strip2.t ........................ ok

===(    2430;95  0/3  49/93  41/93  16/33 )=============================
===(    2431;96  0/3  49/93  42/93  16/33 )=============================
===(    2436;97  0/3  50/93  46/93  16/33 )=============================
===(    2442;101  0/3  50/93  50/93  18/33 )============================
===(    2443;102  0/3  50/93  50/93  19/33 )============================
===(    2444;103  0/3  50/93  50/93  20/33 )============================
===(    2447;104  0/3  51/93  50/93  22/33 )============================
===(    2450;105  0/3  53/93  51/93  22/33 )============================
===(    2467;106  0/3  59/93  59/93  25/33 )============================
===(    2468;108  0/3  59/93  59/93  26/33 )============================
===(    2471;109  0/3  59/93  59/93  29/33 )============================
                                                                        

t/timeout.t ....................... ok

===(    2475;109  0/3  59/93  59/93 )===================================
===(    2476;113  0/3  60/93  59/93 )===================================
===(    2481;114  0/3  64/93  60/93 )===================================
===(    2489;115  0/3  68/93  64/93 )===================================
===(    2494;122  0/3  69/93  68/93 )===================================
===(    2500;123  0/3  74/93  69/93 )===================================
===(    2511;124  0/3  77/93  77/93 )===================================
===(    2512;131  0/3  78/93  77/93 )===================================
===(    2520;132  0/3  85/93  78/93 )===================================
===(    2526;133  0/3  86/93  83/93 )===================================
===(    2530;140  0/3  87/93  86/93 )===================================
===(    2533;141  0/3  89/93  87/93 )===================================
===(    2536;142  0/3  90/93  89/93 )===================================
===(    2538;143  0/3  91/93  90/93 )===================================
                                                                        

t/spamd_kill_restart.t ............ ok

===(    2541;143  0/3  91/93 )==========================================
===(    2542;144  0/3  92/93 )==========================================
                                                                        

t/spamd_kill_restart_rr.t ......... ok
t/debug.t ......................... 
t/debug.t ......................... 1/3 
                                         
t/debug.t ......................... ok

Test Summary Report
-------------------
t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
Files=216, Tests=3673, 319 wallclock secs ( 2.06 usr  0.49 sys + 266.03 cusr 96.77 csys = 365.35 CPU)
Result: FAIL
Failed 1/216 test programs. 6/3673 subtests failed.
make: *** [Makefile:1518: test_dynamic] Error 255
```
