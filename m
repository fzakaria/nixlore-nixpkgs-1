From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] trafficserver: 9.2.5 -> 9.2.7
Date: Sun, 08 Dec 2024 06:59:04 +0000
Message-ID: <363086.r2486743806@nixpkgs.nixlore.dev>
In-Reply-To: <363086@nixpkgs.nixlore.dev>
References: <363086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363086#pullrequestreview-2486743806
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems some tests are flakey

  Logs
```
PASS: test_RefCountCache
============================================================================
Testsuite summary for Apache Traffic Server 9.2.7
============================================================================
# TOTAL: 1
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
make[4]: Leaving directory '/build/source/iocore/hostdb'
make[3]: Leaving directory '/build/source/iocore/hostdb'
make[2]: Leaving directory '/build/source/iocore/hostdb'
Making check in utils
make[2]: Entering directory '/build/source/iocore/utils'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/build/source/iocore/utils'
Making check in cache
make[2]: Entering directory '/build/source/iocore/cache'
make  test_Cache test_RWW test_Alternate_L_to_S test_Alternate_S_to_L test_Alternate_L_to_S_remove_L test_Alternate_L_to_S_remove_S test_Alternate_S_to_L_remove_S test_Alternate_S_to_L_remove_L test_Update_L_to_S test_Update_S_to_L test_Update_header
make[3]: Entering directory '/build/source/iocore/cache'
  CXX      test/test_Cache-main.o
  CXX      test/test_Cache-stub.o
  CXX      test/test_Cache-CacheTestHandler.o
  CXX      test/test_Cache-test_Cache.o
  CXX      test/test_RWW-main.o
  CXX      test/test_RWW-stub.o
  CXX      test/test_RWW-CacheTestHandler.o
  CXX      test/test_RWW-test_RWW.o
  CXX      test/test_Alternate_L_to_S-main.o
  CXX      test/test_Alternate_L_to_S-stub.o
  CXX      test/test_Alternate_L_to_S-CacheTestHandler.o
  CXX      test/test_Alternate_L_to_S-test_Alternate_L_to_S.o
  CXX      test/test_Alternate_S_to_L-main.o
  CXX      test/test_Alternate_S_to_L-stub.o
  CXX      test/test_Alternate_S_to_L-CacheTestHandler.o
  CXX      test/test_Alternate_S_to_L-test_Alternate_S_to_L.o
  CXX      test/test_Alternate_L_to_S_remove_L-main.o
  CXX      test/test_Alternate_L_to_S_remove_L-stub.o
  CXX      test/test_Alternate_L_to_S_remove_L-CacheTestHandler.o
  CXX      test/test_Alternate_L_to_S_remove_L-test_Alternate_L_to_S_remove_L.o
  CXX      test/test_Alternate_L_to_S_remove_S-main.o
  CXX      test/test_Alternate_L_to_S_remove_S-stub.o
  CXX      test/test_Alternate_L_to_S_remove_S-CacheTestHandler.o
  CXX      test/test_Alternate_L_to_S_remove_S-test_Alternate_L_to_S_remove_S.o
  CXX      test/test_Alternate_S_to_L_remove_S-main.o
  CXX      test/test_Alternate_S_to_L_remove_S-stub.o
  CXX      test/test_Alternate_S_to_L_remove_S-CacheTestHandler.o
  CXX      test/test_Alternate_S_to_L_remove_S-test_Alternate_S_to_L_remove_S.o
  CXX      test/test_Alternate_S_to_L_remove_L-main.o
  CXX      test/test_Alternate_S_to_L_remove_L-stub.o
  CXX      test/test_Alternate_S_to_L_remove_L-CacheTestHandler.o
  CXX      test/test_Alternate_S_to_L_remove_L-test_Alternate_S_to_L_remove_L.o
  CXX      test/test_Update_L_to_S-main.o
  CXX      test/test_Update_L_to_S-stub.o
  CXX      test/test_Update_L_to_S-CacheTestHandler.o
  CXX      test/test_Update_L_to_S-test_Update_L_to_S.o
  CXX      test/test_Update_S_to_L-main.o
  CXX      test/test_Update_S_to_L-stub.o
  CXX      test/test_Update_S_to_L-CacheTestHandler.o
  CXX      test/test_Update_S_to_L-test_Update_S_to_L.o
  CXX      test/test_Update_header-main.o
  CXX      test/test_Update_header-stub.o
  CXX      test/test_Update_header-CacheTestHandler.o
  CXX      test/test_Update_header-test_Update_header.o
  CXXLD    test_Cache
  CXXLD    test_RWW
  CXXLD    test_Alternate_L_to_S
  CXXLD    test_Alternate_S_to_L
  CXXLD    test_Alternate_L_to_S_remove_L
  CXXLD    test_Alternate_L_to_S_remove_S
  CXXLD    test_Alternate_S_to_L_remove_S
  CXXLD    test_Alternate_S_to_L_remove_L
  CXXLD    test_Update_L_to_S
  CXXLD    test_Update_S_to_L
  CXXLD    test_Update_header
make[3]: Leaving directory '/build/source/iocore/cache'
make  check-TESTS
make[3]: Entering directory '/build/source/iocore/cache'
make[4]: Entering directory '/build/source/iocore/cache'
PASS: test_Cache
PASS: test_Alternate_S_to_L
PASS: test_Alternate_L_to_S
PASS: test_RWW
PASS: test_Alternate_L_to_S_remove_L
../../build/_aux/test-driver: line 112: 44729 Aborted                 (core dumped) "$@" >> "$log_file" 2>&1
FAIL: test_Alternate_S_to_L_remove_S
../../build/_aux/test-driver: line 112: 44770 Segmentation fault      (core dumped) "$@" >> "$log_file" 2>&1
FAIL: test_Alternate_S_to_L_remove_L
PASS: test_Alternate_L_to_S_remove_S
PASS: test_Update_L_to_S
PASS: test_Update_S_to_L
PASS: test_Update_header
==============================================================
   Apache Traffic Server 9.2.7: iocore/cache/test-suite.log
==============================================================

# TOTAL: 11
# PASS:  9
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_Alternate_S_to_L_remove_S
====================================

hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3164 (ink_cache_init)> (cache_init) proxy.config.cache.ram_cache.size = -1 = 0Mb
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3173 (ink_cache_init)> (cache_init) proxy.config.cache.limits.http.max_alts = 5
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3176 (ink_cache_init)> (cache_init) proxy.config.cache.log.alternate.eviction = 0
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3179 (ink_cache_init)> (cache_init) cache_config_ram_cache_cutoff = 4194304 = 4Mb
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3183 (ink_cache_init)> (cache_init) proxy.config.cache.permit.pinning = 0
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3186 (ink_cache_init)> (cache_init) proxy.config.cache.dir.sync_frequency = 60
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3189 (ink_cache_init)> (cache_init) proxy.config.cache.select_alternate = 1
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3192 (ink_cache_init)> (cache_init) proxy.config.cache.max_doc_size = 0 = 0Mb
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3196 (ink_cache_init)> (cache_init) proxy.config.cache.mutex_retry_delay = 2ms
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3199 (ink_cache_init)> (cache_init) proxy.config.cache.read_while_writer.max_retries = 10
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3202 (ink_cache_init)> (cache_init) proxy.config.cache.read_while_writer_retry.delay = 50ms
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3205 (ink_cache_init)> (cache_init) proxy.config.cache.hit_evacuate_percent = 0
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3208 (ink_cache_init)> (cache_init) proxy.config.cache.hit_evacuate_size_limit = 0
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3221 (ink_cache_init)> (cache_init) proxy.config.cache.max_disk_errors = 5
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3224 (ink_cache_init)> (cache_init) proxy.config.cache.agg_write_backlog = 5242880
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3227 (ink_cache_init)> (cache_init) proxy.config.cache.enable_checksum = 0
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3230 (ink_cache_init)> (cache_init) proxy.config.cache.alt_rewrite_max_size = 4096
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Cache.cc:3235 (ink_cache_init)> (cache_init) proxy.config.cache.enable_read_while_writer = 1
[Dec  8 06:52:31.500] lt-test_Alterna NOTE: storage.config loading ...
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Store.cc:314 (read_config)> (cache_init) Store::read_config, fd = -1, "/build/source/iocore/cache/test/storage.config"
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Store.cc:343 (read_config)> (cache_init) Store::read_config: "var/trafficserver"
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Store.cc:381 (read_config)> (cache_init) Store::read_config - ns = new Span; ns->init("/build/cachetest.DMnVY7/var/trafficserver",268435456), forced volume=-1
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Store.cc:573 (init)> (cache_init) initialized span '/build/cachetest.DMnVY7/var/trafficserver'
[Dec  8 06:52:31.500] lt-test_Alterna DEBUG: <Store.cc:574 (init)> (cache_init) hw_sector_size=4096, size=268435456, blocks=32768, disk_id=2050/3836995, file_pathname=0
[Dec  8 06:52:31.500] lt-test_Alterna NOTE: storage.config finished loading
[Dec  8 06:52:31.501] lt-test_Alterna NOTE: volume.config loading ...
[Dec  8 06:52:31.501] lt-test_Alterna WARNING: Cannot open the config file: /build/source/iocore/cache/test/volume.config - No such file or directory
[Dec  8 06:52:31.501] lt-test_Alterna NOTE: volume.config finished loading
[Dec  8 06:52:31.509] lt-test_Alterna DEBUG: <Cache.cc:747 (start_internal)> (cache_hosting) Disk: 1:/build/cachetest.DMnVY7/var/trafficserver/cache.db, blocks: 32767
[Dec  8 06:52:31.510] [ET_NET 0] WARNING: disk header different for disk /build/cachetest.DMnVY7/var/trafficserver/cache.db: clearing the disk
[Dec  8 06:52:32.586] [ET_NET 0] NOTE: Clearing Disk: /build/cachetest.DMnVY7/var/trafficserver/cache.db
[Dec  8 06:52:32.588] [ET_NET 0] DEBUG: <Cache.cc:2747 (cplist_reconfigure)> (cache_hosting) blocks = 32766
[Dec  8 06:52:32.589] [ET_NET 0] DEBUG: <Cache.cc:833 (diskInitialized)> (cache_hosting) Disk: 0:/build/cachetest.DMnVY7/var/trafficserver/cache.db: Vol Blocks: 1: Free space: 0
[Dec  8 06:52:32.589] [ET_NET 0] DEBUG: <Cache.cc:836 (diskInitialized)> (cache_hosting)        Vol: 0 Size: 32766
[Dec  8 06:52:32.589] [ET_NET 0] DEBUG: <Cache.cc:839 (diskInitialized)> (cache_hosting)        Block No: 0 Size: 32766 Free: 0
[Dec  8 06:52:32.589] [ET_NET 0] DEBUG: <Cache.cc:2090 (open)> (cache_init) Cache::open - proxy.config.cache.min_average_object_size = 8000
[Dec  8 06:52:32.591] [ET_NET 0] DEBUG: <Cache.cc:1279 (init)> (cache_init) Vol /build/cachetest.DMnVY7/var/trafficserver/cache.db 16384:32766: allocating 352256 directory bytes for a 268419072 byte volume (0.131234%)
[Dec  8 06:52:32.591] [ET_NET 0] NOTE: clearing cache directory '/build/cachetest.DMnVY7/var/trafficserver/cache.db 16384:32766'
[Dec  8 06:52:35.897] [ET_NET 0] WARNING: Cannot open the config file: /build/source/iocore/cache/test/hosting.config - No such file or directory
[Dec  8 06:52:35.897] [ET_NET 0] NOTE: hosting.config loading ...
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <CacheHosting.cc:432 (Init)> (cache_hosting) Host Record: 0xfffff0004d38, Volume: 0, size: 32766
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:1903 (build_vol_hash_table)> (cache_init) build_vol_hash_table index 0 mapped to 0 requested 32707 got 32707
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:886 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - theCache, total_size = 32766 = 255 MB
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:915 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - caches_ready=0x9, gnvol=1
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:935 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - cache_config_ram_cache_size == AUTO_SIZE_RAM_CACHE
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:942 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - ram_cache_bytes = 352256 = 0Mb
[Dec  8 06:52:35.897] [ET_NET 0] DEBUG: <Cache.cc:948 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - total_cache_bytes = 268066816 = 255Mb
[Dec  8 06:52:35.897] [ET_NET 0] NOTE: cache enabled
[Dec  8 06:52:35.901] lt-test_Alterna DEBUG: <main.h:78 (start_event)> (cache_test) cache init successfully
[Dec  8 06:52:35.903] lt-test_Alterna DEBUG: <main.cc:224 (start_test)> (cache test) start write test
[Dec  8 06:52:35.903] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:35.903] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:35.939] lt-test_Alterna DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:35.939] lt-test_Alterna DEBUG: <main.cc:291 (start_test)> (cache test) start read test
[Dec  8 06:52:35.940] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:35.940] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:35.940] lt-test_Alterna DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 725977E4797FB98E29E0E8D8117552DA. Length: data payload=0 this fragment=2240 total doc=10240 prefix=2240
[Dec  8 06:52:35.966] lt-test_Alterna DEBUG: <CacheRead.cc:1202 (openReadStartHead)> (cache_read) CacheReadStartHead - read 725977E4797FB98E29E0E8D8117552DA target 12C4B83A40B57A733A27BC1AA6445BBD - multi 2240 of 10240 bytes, 0 fragments
[Dec  8 06:52:35.966] lt-test_Alterna DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 12C4B83A40B57A733A27BC1AA6445BBD. Length: data payload=10240 this fragment=10312 total doc=10240 prefix=72
[Dec  8 06:52:35.967] lt-test_Alterna DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:35.967] lt-test_Alterna DEBUG: <main.cc:224 (start_test)> (cache test) start write test
[Dec  8 06:52:35.967] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:35.967] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:44.614] [ET_NET 0] DEBUG: <main.cc:291 (start_test)> (cache test) start read test
[Dec  8 06:52:44.614] [ET_NET 0] DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:44.614] [ET_NET 0] DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0f880
[Dec  8 06:52:45.232] [ET_NET 0] DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:46.016] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment CC6DF7BC1BFCFC52FA22DF8C4B3B937A. Length: data payload=1048504 this fragment=1048576 total doc=1050624 prefix=72
[Dec  8 06:52:46.085] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment B090E7EBF195A46188BF04C0AE11FADB. Length: data payload=1048504 this fragment=1048576 total doc=2098176 prefix=72
[Dec  8 06:52:46.147] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 6FC634D9CFAF6685D75BA18DB8DC832B. Length: data payload=1048504 this fragment=1048576 total doc=3145728 prefix=72
[Dec  8 06:52:46.249] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 49BC1C523E954BC84304071A9EAD1358. Length: data payload=1048504 this fragment=1048576 total doc=4196352 prefix=72
[Dec  8 06:52:46.352] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 4AF1D7C77E184E2E9DA50B5A36990B4E. Length: data payload=1048504 this fragment=1048576 total doc=5243904 prefix=72
[Dec  8 06:52:46.439] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment C3191C9968239DDF8FE42AB311BFCF90. Length: data payload=1048504 this fragment=1048576 total doc=6291456 prefix=72
[Dec  8 06:52:46.541] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 64890786D536B6E6919116DC95E9BE1E. Length: data payload=1048504 this fragment=1048576 total doc=7342080 prefix=72
[Dec  8 06:52:46.642] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment AF471EFABA1C9EB30D0427334641C671. Length: data payload=1048504 this fragment=1048576 total doc=8389632 prefix=72
[Dec  8 06:52:46.729] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 3B21E52C1B0143617A45F8A660A5C4BD. Length: data payload=1048504 this fragment=1048576 total doc=9437184 prefix=72
[Dec  8 06:52:46.829] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment B8EEB669B319A0353B23444831835150. Length: data payload=1048504 this fragment=1048576 total doc=10485760 prefix=72
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment BE0BA90816417F19E9E23DD69727AB4B. Length: data payload=720 this fragment=792 total doc=10485760 prefix=72
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0f880
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <main.cc:291 (start_test)> (cache test) start read test
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0f880
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment CDEE49182A1F3EF952E1A9886F6411DB. Length: data payload=0 this fragment=4488 total doc=10485760 prefix=4488
[Dec  8 06:52:46.848] [ET_NET 0] DEBUG: <CacheRead.cc:1202 (openReadStartHead)> (cache_read) CacheReadStartHead - read CDEE49182A1F3EF952E1A9886F6411DB target 12C4B83A40B57A733A27BC1AA6445BBD - multi 4488 of 10485760 bytes, 0 fragments
[Dec  8 06:52:46.912] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 12C4B83A40B57A733A27BC1AA6445BBD. Length: data payload=10240 this fragment=10312 total doc=10240 prefix=72

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lt-test_Alternate_S_to_L_remove_S is a Catch v2.13.8 host application.
Run with -? for options

-------------------------------------------------------------------------------
cache write -> read
-------------------------------------------------------------------------------
./test/test_Alternate_S_to_L_remove_S.cc:255
...............................................................................

./test/test_Alternate_S_to_L_remove_S.cc:121: FAILED:
  REQUIRE( false )

terminate called after throwing an instance of 'Catch::TestFailureException'
./test/test_Alternate_S_to_L_remove_S.cc:121: FAILED:
  {Unknown expression after the reported line}
due to a fatal error condition:
  SIGABRT - Abort (abnormal termination) signal

===============================================================================
test cases:  1 |  0 passed | 1 failed
assertions: 34 | 32 passed | 2 failed

FAIL test_Alternate_S_to_L_remove_S (exit status: 134)

FAIL: test_Alternate_S_to_L_remove_L
====================================

hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[Dec  8 06:52:35.127] lt-test_Alterna DEBUG: <Cache.cc:3164 (ink_cache_init)> (cache_init) proxy.config.cache.ram_cache.size = -1 = 0Mb
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3173 (ink_cache_init)> (cache_init) proxy.config.cache.limits.http.max_alts = 5
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3176 (ink_cache_init)> (cache_init) proxy.config.cache.log.alternate.eviction = 0
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3179 (ink_cache_init)> (cache_init) cache_config_ram_cache_cutoff = 4194304 = 4Mb
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3183 (ink_cache_init)> (cache_init) proxy.config.cache.permit.pinning = 0
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3186 (ink_cache_init)> (cache_init) proxy.config.cache.dir.sync_frequency = 60
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3189 (ink_cache_init)> (cache_init) proxy.config.cache.select_alternate = 1
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3192 (ink_cache_init)> (cache_init) proxy.config.cache.max_doc_size = 0 = 0Mb
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3196 (ink_cache_init)> (cache_init) proxy.config.cache.mutex_retry_delay = 2ms
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3199 (ink_cache_init)> (cache_init) proxy.config.cache.read_while_writer.max_retries = 10
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3202 (ink_cache_init)> (cache_init) proxy.config.cache.read_while_writer_retry.delay = 50ms
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3205 (ink_cache_init)> (cache_init) proxy.config.cache.hit_evacuate_percent = 0
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3208 (ink_cache_init)> (cache_init) proxy.config.cache.hit_evacuate_size_limit = 0
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3221 (ink_cache_init)> (cache_init) proxy.config.cache.max_disk_errors = 5
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3224 (ink_cache_init)> (cache_init) proxy.config.cache.agg_write_backlog = 5242880
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3227 (ink_cache_init)> (cache_init) proxy.config.cache.enable_checksum = 0
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3230 (ink_cache_init)> (cache_init) proxy.config.cache.alt_rewrite_max_size = 4096
[Dec  8 06:52:35.791] lt-test_Alterna DEBUG: <Cache.cc:3235 (ink_cache_init)> (cache_init) proxy.config.cache.enable_read_while_writer = 1
[Dec  8 06:52:35.794] lt-test_Alterna NOTE: storage.config loading ...
[Dec  8 06:52:35.794] lt-test_Alterna DEBUG: <Store.cc:314 (read_config)> (cache_init) Store::read_config, fd = -1, "/build/source/iocore/cache/test/storage.config"
[Dec  8 06:52:35.794] lt-test_Alterna DEBUG: <Store.cc:343 (read_config)> (cache_init) Store::read_config: "var/trafficserver"
[Dec  8 06:52:35.794] lt-test_Alterna DEBUG: <Store.cc:381 (read_config)> (cache_init) Store::read_config - ns = new Span; ns->init("/build/cachetest.hlZggO/var/trafficserver",268435456), forced volume=-1
[Dec  8 06:52:35.794] lt-test_Alterna DEBUG: <Store.cc:573 (init)> (cache_init) initialized span '/build/cachetest.hlZggO/var/trafficserver'
[Dec  8 06:52:35.794] lt-test_Alterna DEBUG: <Store.cc:574 (init)> (cache_init) hw_sector_size=4096, size=268435456, blocks=32768, disk_id=2050/3837007, file_pathname=0
[Dec  8 06:52:35.794] lt-test_Alterna NOTE: storage.config finished loading
[Dec  8 06:52:35.795] lt-test_Alterna NOTE: volume.config loading ...
[Dec  8 06:52:35.795] lt-test_Alterna WARNING: Cannot open the config file: /build/source/iocore/cache/test/volume.config - No such file or directory
[Dec  8 06:52:35.795] lt-test_Alterna NOTE: volume.config finished loading
[Dec  8 06:52:35.838] lt-test_Alterna DEBUG: <Cache.cc:747 (start_internal)> (cache_hosting) Disk: 1:/build/cachetest.hlZggO/var/trafficserver/cache.db, blocks: 32767
[Dec  8 06:52:35.844] [ET_NET 0] WARNING: disk header different for disk /build/cachetest.hlZggO/var/trafficserver/cache.db: clearing the disk
[Dec  8 06:52:37.799] [ET_NET 0] NOTE: Clearing Disk: /build/cachetest.hlZggO/var/trafficserver/cache.db
[Dec  8 06:52:38.013] [ET_NET 0] DEBUG: <Cache.cc:2747 (cplist_reconfigure)> (cache_hosting) blocks = 32766
[Dec  8 06:52:38.013] [ET_NET 0] DEBUG: <Cache.cc:833 (diskInitialized)> (cache_hosting) Disk: 0:/build/cachetest.hlZggO/var/trafficserver/cache.db: Vol Blocks: 1: Free space: 0
[Dec  8 06:52:38.013] [ET_NET 0] DEBUG: <Cache.cc:836 (diskInitialized)> (cache_hosting)        Vol: 0 Size: 32766
[Dec  8 06:52:38.013] [ET_NET 0] DEBUG: <Cache.cc:839 (diskInitialized)> (cache_hosting)        Block No: 0 Size: 32766 Free: 0
[Dec  8 06:52:38.013] [ET_NET 0] DEBUG: <Cache.cc:2090 (open)> (cache_init) Cache::open - proxy.config.cache.min_average_object_size = 8000
[Dec  8 06:52:38.015] [ET_NET 0] DEBUG: <Cache.cc:1279 (init)> (cache_init) Vol /build/cachetest.hlZggO/var/trafficserver/cache.db 16384:32766: allocating 352256 directory bytes for a 268419072 byte volume (0.131234%)
[Dec  8 06:52:38.015] [ET_NET 0] NOTE: clearing cache directory '/build/cachetest.hlZggO/var/trafficserver/cache.db 16384:32766'
[Dec  8 06:52:41.026] [ET_NET 0] WARNING: Cannot open the config file: /build/source/iocore/cache/test/hosting.config - No such file or directory
[Dec  8 06:52:41.026] [ET_NET 0] NOTE: hosting.config loading ...
[Dec  8 06:52:41.026] [ET_NET 0] DEBUG: <CacheHosting.cc:432 (Init)> (cache_hosting) Host Record: 0xfffff0004d38, Volume: 0, size: 32766
[Dec  8 06:52:41.026] [ET_NET 0] DEBUG: <Cache.cc:1903 (build_vol_hash_table)> (cache_init) build_vol_hash_table index 0 mapped to 0 requested 32707 got 32707
[Dec  8 06:52:41.027] [ET_NET 0] DEBUG: <Cache.cc:886 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - theCache, total_size = 32766 = 255 MB
[Dec  8 06:52:41.027] [ET_NET 0] DEBUG: <Cache.cc:915 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - caches_ready=0x9, gnvol=1
[Dec  8 06:52:41.027] [ET_NET 0] DEBUG: <Cache.cc:935 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - cache_config_ram_cache_size == AUTO_SIZE_RAM_CACHE
[Dec  8 06:52:41.027] [ET_NET 0] DEBUG: <Cache.cc:942 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - ram_cache_bytes = 352256 = 0Mb
[Dec  8 06:52:41.027] [ET_NET 0] DEBUG: <Cache.cc:948 (cacheInitialized)> (cache_init) CacheProcessor::cacheInitialized - total_cache_bytes = 268066816 = 255Mb
[Dec  8 06:52:41.028] [ET_NET 0] NOTE: cache enabled
[Dec  8 06:52:41.033] lt-test_Alterna DEBUG: <main.h:78 (start_event)> (cache_test) cache init successfully
[Dec  8 06:52:41.043] lt-test_Alterna DEBUG: <main.cc:224 (start_test)> (cache test) start write test
[Dec  8 06:52:41.044] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:41.044] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:41.092] lt-test_Alterna DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:41.092] lt-test_Alterna DEBUG: <main.cc:291 (start_test)> (cache test) start read test
[Dec  8 06:52:41.092] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:41.092] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:41.092] lt-test_Alterna DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 259DC4392731DB07334EB02C1B63C32E. Length: data payload=0 this fragment=2240 total doc=10240 prefix=2240
[Dec  8 06:52:41.124] lt-test_Alterna DEBUG: <CacheRead.cc:1202 (openReadStartHead)> (cache_read) CacheReadStartHead - read 259DC4392731DB07334EB02C1B63C32E target 5AD1E6D915F0DF1B1EF831770F12DEE2 - multi 2240 of 10240 bytes, 0 fragments
[Dec  8 06:52:41.124] lt-test_Alterna DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 5AD1E6D915F0DF1B1EF831770F12DEE2. Length: data payload=10240 this fragment=10312 total doc=10240 prefix=72
[Dec  8 06:52:41.157] lt-test_Alterna DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:41.157] lt-test_Alterna DEBUG: <main.cc:224 (start_test)> (cache test) start write test
[Dec  8 06:52:41.157] lt-test_Alterna DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0fc40
[Dec  8 06:52:41.157] lt-test_Alterna DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:49.468] [ET_NET 0] DEBUG: <main.cc:291 (start_test)> (cache test) start read test
[Dec  8 06:52:49.506] [ET_NET 0] DEBUG: <Cache.cc:3063 (key_to_vol)> (cache_hosting) Generic volume: f0004d38d for host: www.scw11.com
[Dec  8 06:52:49.506] [ET_NET 0] DEBUG: <P_CacheInternal.h:568 (new_CacheVC)> (cache_new) new 0xc0f880
[Dec  8 06:52:49.938] [ET_NET 0] DEBUG: <P_CacheInternal.h:580 (free_CacheVC)> (cache_free) free 0xc0fc40
[Dec  8 06:52:50.109] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 2225A22CC2E9EC508BFF13B061FDF938. Length: data payload=1048504 this fragment=1048576 total doc=1050624 prefix=72
[Dec  8 06:52:50.235] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 0E742EF381B907A33947F3EB93C0F639. Length: data payload=1048504 this fragment=1048576 total doc=2098176 prefix=72
[Dec  8 06:52:50.318] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 50C12A905F4F76AC148820AEED346ED8. Length: data payload=1048504 this fragment=1048576 total doc=3145728 prefix=72
[Dec  8 06:52:50.391] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 56680F433CC24728A813740E4B299CDB. Length: data payload=1048504 this fragment=1048576 total doc=4196352 prefix=72
[Dec  8 06:52:50.432] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 7692A59F2271BE1B64022DB833A0A862. Length: data payload=1048504 this fragment=1048576 total doc=5243904 prefix=72
[Dec  8 06:52:50.477] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 2DB5F30F82281BAA508719D033B62B03. Length: data payload=1048504 this fragment=1048576 total doc=6291456 prefix=72
[Dec  8 06:52:50.520] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 7D94E76199A9C1C4A2C75E39F8EF276E. Length: data payload=1048504 this fragment=1048576 total doc=7342080 prefix=72
[Dec  8 06:52:50.562] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 8990024E7C5A4473C9C08E8589AB9EE2. Length: data payload=1048504 this fragment=1048576 total doc=8389632 prefix=72
[Dec  8 06:52:50.604] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 7BAE6FD21EAB2A324BAEA87DF13ABB32. Length: data payload=1048504 this fragment=1048576 total doc=9437184 prefix=72
[Dec  8 06:52:50.646] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 204C169FD2894012775AA778C5C659C2. Length: data payload=1048504 this fragment=1048576 total doc=10485760 prefix=72
[Dec  8 06:52:50.646] [ET_NET 0] DEBUG: <Cache.cc:2237 (handleReadDone)> (cache_read) Read complete on fragment 65F5AE5D41CFBC4C64DDB3A6C4B4D710. Length: data payload=720 this fragment=792 total doc=10485760 prefix=72

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lt-test_Alternate_S_to_L_remove_L is a Catch v2.13.8 host application.
Run with -? for options

-------------------------------------------------------------------------------
cache write -> read
-------------------------------------------------------------------------------
./test/test_Alternate_S_to_L_remove_L.cc:257
...............................................................................

./test/test_Alternate_S_to_L_remove_L.cc:219: FAILED:
  {Unknown expression after the reported line}
due to a fatal error condition:
  SIGSEGV - Segmentation violation signal

===============================================================================
test cases:  1 |  0 passed | 1 failed
assertions: 30 | 29 passed | 1 failed

FAIL test_Alternate_S_to_L_remove_L (exit status: 139)

============================================================================
Testsuite summary for Apache Traffic Server 9.2.7
============================================================================
# TOTAL: 11
# PASS:  9
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See iocore/cache/test-suite.log
Please report to dev@trafficserver.apache.org
============================================================================
make[4]: *** [Makefile:2175: test-suite.log] Error 1
make[4]: Leaving directory '/build/source/iocore/cache'
make[3]: *** [Makefile:2283: check-TESTS] Error 2
make[3]: Leaving directory '/build/source/iocore/cache'
make[2]: *** [Makefile:2426: check-am] Error 2
make[2]: Leaving directory '/build/source/iocore/cache'
make[1]: *** [Makefile:605: check-recursive] Error 1
make[1]: Leaving directory '/build/source/iocore'
make: *** [Makefile:899: check-recursive] Error 1
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363086`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- trafficserver
- trafficserver.man
